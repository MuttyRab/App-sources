// Voice typing with a fake microphone that plays a WAV file. Run RabAI with
// a fresh data folder and RABAI_PICK listing a chat model and a speech model
// (e.g. Qwen3-ASR-0.6B-Q8_0.gguf with its mmproj next to it). Then:
//   node e2e/dictation.cjs <url> <outDir> <speech.wav> <expected words>
const { chromium } = require("playwright");
const fs = require("fs");
const path = require("path");

const [url, outDir = "e2e/out", wav, expected = "fellow Americans"] = process.argv.slice(2);
fs.mkdirSync(outDir, { recursive: true });
const results = [];
const check = (name, ok, detail = "") => {
  results.push({ name, ok });
  console.log(`${ok ? "PASS" : "FAIL"}  ${name}${detail ? "  — " + String(detail).slice(0, 200) : ""}`);
};

(async () => {
  const browser = await chromium.launch({
    args: ["--use-fake-ui-for-media-stream", "--use-fake-device-for-media-stream", `--use-file-for-fake-audio-capture=${path.resolve(wav)}`],
  });
  const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
  const errors = [];
  page.on("pageerror", (e) => errors.push(e.message));
  const shot = (n) => page.screenshot({ path: path.join(outDir, n + ".png") });

  await page.goto(url);
  await page.waitForSelector(".center-card", { timeout: 30000 });
  await page.getByRole("button", { name: "Add model files" }).click();
  await page.waitForSelector(".toast", { timeout: 30000 });
  await page.waitForTimeout(600);
  const toasts = (await page.locator(".toast").allTextContents()).join(" | ");
  check("a speech model is recognised when added", /Voice typing is ready/.test(toasts), toasts);
  await page.waitForSelector(".hero-title", { timeout: 300000 });

  check("the message box has a microphone", (await page.getByRole("button", { name: "Dictate" }).count()) === 1);
  await page.getByRole("button", { name: "Dictate" }).click();
  await page.waitForSelector(".dict-bar:not([hidden])", { timeout: 15000 });
  await page.waitForTimeout(1500);
  await shot("d01-recording");
  check("recording shows a waveform and timer", await page.locator(".dict-wave").isVisible() && /0:0\d/.test(await page.locator(".dict-time").textContent()));
  await page.waitForTimeout(10500); // the sample is 11 s long
  await page.getByRole("button", { name: "Stop and insert the text" }).click();
  await page.waitForSelector(".dict-busy:not([hidden])", { timeout: 5000 }).catch(() => {});
  await shot("d02-transcribing");
  await page.waitForFunction(() => document.querySelector("#composer-input")?.value.length > 10, null, { timeout: 120000 });
  const text = await page.locator("#composer-input").inputValue();
  await shot("d03-text");
  check("speech becomes text in the message box", new RegExp(expected, "i").test(text), text);
  check("the text is not sent automatically", (await page.locator(".turn.user").count()) === 0);

  // Cancel throws the recording away.
  await page.locator("#composer-input").fill("");
  await page.getByRole("button", { name: "Dictate" }).click();
  await page.waitForSelector(".dict-bar:not([hidden])");
  await page.waitForTimeout(1500);
  await page.getByRole("button", { name: "Cancel dictation" }).click();
  await page.waitForTimeout(800);
  check("cancel inserts nothing", (await page.locator("#composer-input").inputValue()) === "" && (await page.locator(".dict-bar").isHidden()));

  // Settings show the speech model.
  await page.keyboard.press("Control+,");
  await page.getByRole("tab", { name: "Speech" }).click();
  await page.waitForTimeout(500);
  await shot("d04-settings");
  check("settings show the speech model", /Qwen3/i.test(await page.locator(".settings-layout").textContent()));
  await page.keyboard.press("Escape");

  check("no page errors", errors.length === 0, errors.join(" | "));
  await browser.close();
  const failed = results.filter((r) => !r.ok).length;
  console.log(`\n${results.length - failed}/${results.length} checks passed`);
  process.exit(failed ? 1 : 0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
