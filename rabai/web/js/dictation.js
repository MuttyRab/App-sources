// Voice typing, like ChatGPT's microphone button: record, show a live
// waveform, then turn the speech into text in the message box. Speech is
// recognised on this PC by a small speech model (Qwen3-ASR recommended).
import { S, emit, actions } from "./state.js";
import { api } from "./api.js";
import { h, formatDuration } from "./util.js";
import { icon } from "./icons.js";
import { toast, openModal } from "./ui.js";
import { recordingToWav } from "./attach.js";

const MAX_SECONDS = 5 * 60;

/** Speech setup as reported by the backend (refreshed when needed). */
export async function speechStatus() {
  try {
    S.speech = await api.speech();
  } catch {
    S.speech = null;
  }
  emit("speech");
  return S.speech;
}

/** Shows how to set up voice typing with the recommended model. */
export function openSpeechSetup() {
  const rec = S.speech?.recommended || {};
  const link = (href, text) => h("a", { href, "data-external": "1", text });
  openModal({
    title: "Turn on voice typing",
    className: "modal-small speech-setup",
    content: (body) => {
      body.append(
        h("p", { class: "row-desc", text: `RabAI turns your voice into text on this PC with a small speech model. ${rec.name || "Qwen3-ASR 0.6B"} (${rec.size || "1 GB"}) is fast on older laptops and understands 50+ languages.` }),
        h(
          "ol",
          { class: "setup-steps" },
          h("li", {}, "Download the model: ", link(rec.model, "Qwen3-ASR-0.6B-Q8_0.gguf")),
          h("li", {}, "Download its audio add-on into the same folder: ", link(rec.mmproj, "mmproj-Qwen3-ASR-0.6B-Q8_0.gguf")),
          h("li", { text: "Choose the model file below. RabAI finds the add-on next to it." }),
        ),
        h(
          "div",
          { class: "modal-actions" },
          h("button", {
            type: "button",
            class: "btn btn-primary",
            text: "Choose the model file",
            onclick: async () => {
              try {
                const r = await api.speechAction("pick");
                if (r?.cancelled) return;
                await speechStatus();
                document.querySelector(".overlay .modal-close")?.click();
                toast("Voice typing is ready. Click the microphone to talk.");
              } catch (e) {
                toast(e.message, { kind: "error", timeout: 8000 });
              }
            },
          }),
        ),
      );
    },
  });
}

/** True when there's something that can turn speech into text. */
function canTranscribe() {
  return !!(S.speech?.ready || S.speech?.chatAudio);
}

/**
 * Builds the microphone button and the recording bar for the message box.
 * insert(text) puts the recognised text into the box.
 */
export function createDictation({ composer, insert }) {
  let state = "idle"; // idle | starting | recording | transcribing
  let stream, recorder, audioCtx, analyser, raf, timer, started, chunks, cancelled;
  const levels = [];

  const btn = h("button", { type: "button", class: "icon-btn mic-btn", "aria-label": "Dictate", "data-tip": "Dictate", html: icon("mic", 20), onclick: () => start() });
  const canvas = h("canvas", { class: "dict-wave", "aria-hidden": "true" });
  const clock = h("span", { class: "dict-time", text: "0:00" });
  const bar = h(
    "div",
    { class: "dict-bar", hidden: true, role: "status", "aria-label": "Recording" },
    canvas,
    clock,
    h("button", { type: "button", class: "icon-btn dict-cancel", "aria-label": "Cancel dictation", "data-tip": "Cancel", html: icon("x", 20), onclick: () => finish(false) }),
    h("button", { type: "button", class: "dict-done", "aria-label": "Stop and insert the text", "data-tip": "Done", html: icon("check", 20), onclick: () => finish(true) }),
  );
  const busy = h("div", { class: "dict-busy", hidden: true, role: "status" }, h("span", { class: "spinner" }), h("span", { class: "shimmer", text: "Turning speech into text" }));

  const setState = (s) => {
    state = s;
    composer.classList.toggle("dictating", s === "recording" || s === "starting");
    composer.classList.toggle("transcribing", s === "transcribing");
    bar.hidden = !(s === "recording" || s === "starting");
    busy.hidden = s !== "transcribing";
    btn.disabled = s !== "idle";
  };

  async function start() {
    if (state !== "idle") return;
    if (!canTranscribe()) await speechStatus(); // the chat model may have changed
    if (!canTranscribe()) return openSpeechSetup();
    if (!navigator.mediaDevices?.getUserMedia || !window.MediaRecorder) return toast("Voice typing isn't available in this window.");
    setState("starting");
    if (S.speech?.ready) api.speechAction("warm").catch(() => {});
    try {
      stream = await navigator.mediaDevices.getUserMedia({ audio: { channelCount: 1, echoCancellation: true, noiseSuppression: true, autoGainControl: true } });
    } catch (e) {
      setState("idle");
      if (e?.name === "NotAllowedError") toast("RabAI isn't allowed to use the microphone. Allow it when asked, or in Windows Settings → Privacy & security → Microphone.", { timeout: 9000 });
      else if (e?.name === "NotFoundError") toast("No microphone was found. Plug one in or check Windows sound settings.");
      else toast("The microphone couldn't be opened: " + (e?.message || e));
      return;
    }
    chunks = [];
    cancelled = false;
    recorder = new MediaRecorder(stream);
    recorder.ondataavailable = (e) => e.data?.size && chunks.push(e.data);
    recorder.onstop = onStopped;
    recorder.start(250);
    audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    analyser = audioCtx.createAnalyser();
    analyser.fftSize = 1024;
    audioCtx.createMediaStreamSource(stream).connect(analyser);
    levels.length = 0;
    started = Date.now();
    setState("recording");
    draw();
    timer = setInterval(() => {
      const sec = (Date.now() - started) / 1000;
      clock.textContent = formatClock(sec);
      if (sec >= MAX_SECONDS) finish(true);
    }, 250);
  }

  function formatClock(sec) {
    const s = Math.floor(sec);
    return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;
  }

  function draw() {
    const data = new Uint8Array(analyser.fftSize);
    const tick = () => {
      if (state !== "recording") return;
      analyser.getByteTimeDomainData(data);
      let sum = 0;
      for (const v of data) sum += ((v - 128) / 128) ** 2;
      levels.push(Math.min(1, Math.sqrt(sum / data.length) * 4));
      const dpr = window.devicePixelRatio || 1;
      const w = canvas.clientWidth, hgt = canvas.clientHeight;
      if (canvas.width !== w * dpr) canvas.width = w * dpr;
      if (canvas.height !== hgt * dpr) canvas.height = hgt * dpr;
      const g = canvas.getContext("2d");
      g.setTransform(dpr, 0, 0, dpr, 0, 0);
      g.clearRect(0, 0, w, hgt);
      g.fillStyle = getComputedStyle(canvas).color;
      const step = 4;
      const n = Math.floor(w / step);
      const recent = levels.slice(-n);
      recent.forEach((lv, i) => {
        const bh = Math.max(2, lv * hgt * 0.9);
        const x = w - (recent.length - i) * step;
        g.beginPath();
        if (g.roundRect) g.roundRect(x, (hgt - bh) / 2, 2, bh, 1);
        else g.rect(x, (hgt - bh) / 2, 2, bh);
        g.fill();
      });
      raf = requestAnimationFrame(tick);
    };
    tick();
  }

  function release() {
    cancelAnimationFrame(raf);
    clearInterval(timer);
    stream?.getTracks().forEach((t) => t.stop());
    audioCtx?.close?.();
    stream = audioCtx = analyser = null;
  }

  function finish(keep) {
    if (state !== "recording") {
      if (state === "starting") setState("idle");
      return;
    }
    cancelled = !keep;
    if (recorder?.state !== "inactive") recorder.stop();
    else onStopped();
  }

  async function onStopped() {
    release();
    if (cancelled || !chunks.length) {
      setState("idle");
      return;
    }
    setState("transcribing");
    try {
      const wav = await recordingToWav(new Blob(chunks, { type: recorder.mimeType || "audio/webm" }));
      const lang = S.settings.dictation?.language || "";
      const res = await fetch("/api/transcribe" + (lang ? "?lang=" + encodeURIComponent(lang) : ""), { method: "POST", body: wav });
      const j = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(j?.error?.message || "The speech couldn't be turned into text.");
      const text = (j.text || "").trim();
      setState("idle"); // show the message box again before measuring it
      if (text) insert(text);
      else toast("No speech was heard. Try again a little closer to the microphone.");
    } catch (e) {
      toast(e.message, { kind: "error", timeout: 8000 });
      if (/No speech model/.test(e.message)) openSpeechSetup();
    } finally {
      setState("idle");
    }
  }

  document.addEventListener("keydown", (e) => {
    if (state !== "recording") return;
    if (e.key === "Escape") {
      e.preventDefault();
      e.stopPropagation();
      finish(false);
    } else if (e.key === "Enter") {
      e.preventDefault();
      e.stopPropagation();
      finish(true);
    }
  }, true);

  return { button: btn, bar, busy, start, isActive: () => state !== "idle" };
}
