package lite.x.qin;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.inputmethod.EditorInfo;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.PermissionRequest;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.URLUtil;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebStorage;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.webkit.WebViewRenderProcess;
import android.webkit.WebViewRenderProcessClient;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * A light wrapper around mobile x.com for small phones (Qin F21 Pro).
 * Carries over the Code app's wrapper features; see x-app/README.md.
 */
public class MainActivity extends Activity {
    static final String VERSION = "1.3";
    static final int ICON = 0x7F020001; // R.drawable.ic_fg, written by tools/mkres.py
    static final String HOME = "https://x.com/home";
    private static final int REQ_FILE = 7;
    private static final int MIN_WEBVIEW = 115;
    private static final int ALERT_ID = 2;

    private static final int[] WIDTHS = {0, 320, 360, 400};
    private static final String[] WIDTH_LABELS = {
            "Phone's display size (largest, recommended)", "320 px (smaller)", "360 px (small)", "400 px (smallest)"};
    private static final int[] TEXT = {60, 70, 85, 100, 115, 130, 150, 0};

    // Ad and analytics hosts that the X site works fine without.
    private static final String[] TRACKERS = {
            "ads-twitter.com", "ads-api.twitter.com", "analytics.twitter.com", "google-analytics.com",
            "googletagmanager.com", "doubleclick.net", "googlesyndication.com", "googleadservices.com",
            "scorecardresearch.com", "app.link", "branch.io"};

    private final Handler ui = new Handler(Looper.getMainLooper());
    private SharedPreferences prefs;
    private FrameLayout root;
    private WebView web;
    private ProgressBar bar;
    private TextView errorView;
    private TextView pill;
    private View customView;
    private WebView popup; // Google or Apple sign-in window, shown over X
    private WebChromeClient.CustomViewCallback customCb;
    private ValueCallback<Uri[]> fileCb;
    private ConnectivityManager.NetworkCallback netCb;
    private String pageJs = "";
    private String outlineJs = "";
    private volatile boolean blockTrackers = true;
    private boolean online = true;
    private boolean paused;
    private boolean longBack;
    private long lastEscAt;
    private int imeLift;
    private int hangStrikes;
    private int unread;
    private int notified;
    private String lastUrl = HOME;

    // ------------------------------------------------------------------ lifecycle

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        prefs = getSharedPreferences("x", MODE_PRIVATE);
        blockTrackers = prefs.getBoolean("block", true);
        pageJs = asset("x.js");
        outlineJs = asset("outline.js");

        root = new FrameLayout(this);
        root.setBackgroundColor(bgColor());

        bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setIndeterminate(false);
        bar.setMax(100);
        bar.setProgressTintList(ColorStateList.valueOf(0xFF1D9BF0));
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(0));
        FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(-1, dp(3), Gravity.TOP);
        blp.topMargin = -dp(1);
        bar.setLayoutParams(blp);

        errorView = new TextView(this);
        errorView.setText("Can't reach x.com\n\nTap or press OK to retry");
        errorView.setGravity(Gravity.CENTER);
        errorView.setTextSize(18);
        errorView.setTextColor(isNight() ? 0xFFE7E9EA : 0xFF0F1419);
        errorView.setBackgroundColor(bgColor());
        errorView.setFocusable(true);
        errorView.setClickable(true);
        errorView.setVisibility(View.GONE);
        errorView.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                retry();
            }
        });

        createWebView();
        root.addView(bar);
        root.addView(errorView, new FrameLayout.LayoutParams(-1, -1));
        buildPill();
        setContentView(root);
        applyKeyboardMode();
        registerNetwork();

        if (state == null || web.restoreState(state) == null) {
            web.loadUrl(urlFrom(getIntent()));
        }
        handleShared(getIntent());
        checkWebView();
        if (Build.VERSION.SDK_INT >= 33
                && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 3);
        }
        int c = prefs.getInt("barColor", 0);
        if (c != 0) setBars(c);
        setTaskDescription(new ActivityManager.TaskDescription(null, null, c != 0 ? c : bgColor()));
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (handleShared(intent)) return;
        Uri u = intent.getData();
        if (u != null && web != null) {
            if (isX(u)) web.loadUrl(normalize(u).toString());
            else if (isInternal(u)) web.loadUrl(u.toString());
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        paused = false;
        if (web != null) {
            web.resumeTimers();
            web.onResume();
        }
        notified = unread;
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        nm.cancel(ALERT_ID);
        ui.removeCallbacks(unreadPoll);
        updateKeepAlive();
    }

    @Override
    protected void onPause() {
        paused = true;
        if (web != null) {
            // Pause sound and video when leaving the app.
            web.evaluateJavascript("[].forEach.call(document.querySelectorAll('video,audio'),function(v){try{v.pause()}catch(e){}})", null);
            if (alertsOn()) {
                // Keep the page running so X can update its unread count.
                ui.removeCallbacks(unreadPoll);
                ui.postDelayed(unreadPoll, 60000);
            } else {
                web.onPause();
            }
        }
        CookieManager.getInstance().flush();
        super.onPause();
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        if (web != null) web.saveState(out);
    }

    @Override
    public void onConfigurationChanged(Configuration c) {
        super.onConfigurationChanged(c);
        applySettings();
    }

    @Override
    protected void onDestroy() {
        ui.removeCallbacksAndMessages(null);
        if (isFinishing()) stopService(new Intent(this, KeepAlive.class));
        if (netCb != null) {
            try {
                ((ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE)).unregisterNetworkCallback(netCb);
            } catch (Exception ignored) {
            }
        }
        if (web != null) {
            root.removeView(web);
            web.destroy();
            web = null;
        }
        super.onDestroy();
    }

    // ------------------------------------------------------------------ web view

    private void createWebView() {
        web = new WebView(this);
        web.setBackgroundColor(prefs.getInt("barColor", bgColor()));
        web.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        web.setVerticalScrollBarEnabled(false);
        web.setHorizontalScrollBarEnabled(false);
        web.setFocusable(true);
        web.setFocusableInTouchMode(true);
        web.setRendererPriorityPolicy(WebView.RENDERER_PRIORITY_IMPORTANT, false);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setCacheMode(WebSettings.LOAD_DEFAULT);
        s.setUseWideViewPort(true);
        s.setLoadWithOverviewMode(true);
        s.setSupportZoom(false);
        s.setBuiltInZoomControls(false);
        s.setDisplayZoomControls(false);
        s.setSupportMultipleWindows(true); // links X opens in a "new tab" go to the browser

        s.setJavaScriptCanOpenWindowsAutomatically(false);
        s.setMediaPlaybackRequiresUserGesture(!prefs.getBoolean("autoplay", false));
        s.setGeolocationEnabled(false);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(true);
        s.setLoadsImagesAutomatically(true);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        CookieManager cm = CookieManager.getInstance();
        cm.setAcceptCookie(true);
        cm.setAcceptThirdPartyCookies(web, true); // X's sign-in check (Arkose) runs in a frame
        web.addJavascriptInterface(new Bridge(), "XApp");
        web.setWebViewClient(new Client());
        web.setWebChromeClient(new Chrome());
        if (Build.VERSION.SDK_INT >= 29) {
            web.setWebViewRenderProcessClient(new WebViewRenderProcessClient() {
                public void onRenderProcessUnresponsive(WebView v, WebViewRenderProcess p) {
                    if (p != null && ++hangStrikes >= 6) {
                        hangStrikes = 0;
                        p.terminate();
                    }
                }

                public void onRenderProcessResponsive(WebView v, WebViewRenderProcess p) {
                    hangStrikes = 0;
                }
            });
        }
        web.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View v, MotionEvent e) {
                if (e.getAction() == MotionEvent.ACTION_UP && imeLift > 0) {
                    ui.postDelayed(new Runnable() {
                        public void run() {
                            liftFor(imeLift);
                        }
                    }, 250);
                }
                return false;
            }
        });
        web.setDownloadListener(new android.webkit.DownloadListener() {
            public void onDownloadStart(String url, String ua, String cd, String mime, long len) {
                download(url, ua, cd, mime);
            }
        });
        applySettings();
        root.addView(web, 0);
    }

    private void applySettings() {
        if (web == null) return;
        web.getSettings().setTextZoom(textZoom());
        inject();
    }

    private void inject() {
        if (web == null || pageJs.isEmpty()) return;
        String url = web.getUrl();
        if (url == null || !isX(Uri.parse(url))) return;
        try {
            JSONObject cfg = new JSONObject();
            cfg.put("width", prefs.getInt("w", 0));
            cfg.put("smooth", prefs.getBoolean("smooth", true));
            cfg.put("textZoom", web.getSettings().getTextZoom());
            cfg.put("fontScale", getResources().getConfiguration().fontScale);
            web.evaluateJavascript("window.__xqCfg=" + cfg + ";window.__xqVer='" + VERSION + "';" + pageJs, null);
        } catch (Exception ignored) {
        }
    }

    private class Client extends WebViewClient {
        @Override
        public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
            if (!r.isForMainFrame()) return false;
            return route(r.getUrl());
        }

        @Override
        public void onPageStarted(WebView v, String url, Bitmap fav) {
            bar.setVisibility(View.VISIBLE);
            lastUrl = url;
        }

        @Override
        public void onPageCommitVisible(WebView v, String url) {
            errorView.setVisibility(View.GONE);
            inject();
        }

        @Override
        public void onPageFinished(WebView v, String url) {
            bar.setVisibility(View.GONE);
            inject();
        }

        @Override
        public void doUpdateVisitedHistory(WebView v, String url, boolean reload) {
            lastUrl = url;
            inject();
        }

        @Override
        public void onReceivedError(WebView v, WebResourceRequest r, WebResourceError e) {
            if (r.isForMainFrame()) showError(r.getUrl().toString());
        }

        @Override
        public void onReceivedHttpError(WebView v, WebResourceRequest r, WebResourceResponse res) {
            if (r.isForMainFrame() && res.getStatusCode() >= 500) showError(r.getUrl().toString());
        }

        @Override
        public boolean onRenderProcessGone(WebView v, RenderProcessGoneDetail d) {
            String url = v.getUrl() != null ? v.getUrl() : lastUrl;
            root.removeView(v);
            v.destroy();
            if (v == web) web = null;
            if (!isFinishing()) {
                createWebView();
                web.loadUrl(url);
            }
            return true;
        }

        @Override
        public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
            if (!blockTrackers) return null;
            Uri u = r.getUrl();
            String host = u.getHost();
            if (host == null) return null;
            boolean block = false;
            for (String t : TRACKERS) {
                if (is(host, t)) {
                    block = true;
                    break;
                }
            }
            String path = u.getPath();
            // X's own usage logging ("jot") isn't needed for anything you see.
            if (!block && path != null && path.contains("/jot/") && (is(host, "x.com") || is(host, "twitter.com"))) {
                block = true;
            }
            if (!block) return null;
            Map<String, String> h = new HashMap<>();
            h.put("Access-Control-Allow-Origin", "*");
            return new WebResourceResponse("text/plain", "utf-8", 204, "No Content", h,
                    new ByteArrayInputStream(new byte[0]));
        }
    }

    private class Chrome extends WebChromeClient {
        @Override
        public void onProgressChanged(WebView v, int p) {
            bar.setProgress(p);
            bar.setVisibility(p < 100 ? View.VISIBLE : View.GONE);
        }

        @Override
        public boolean onConsoleMessage(android.webkit.ConsoleMessage m) {
            return true;
        }

        @Override
        public boolean onShowFileChooser(WebView v, ValueCallback<Uri[]> cb, FileChooserParams p) {
            if (fileCb != null) fileCb.onReceiveValue(null);
            fileCb = cb;
            Intent i = p.createIntent();
            String[] types = p.getAcceptTypes();
            List<String> mimes = new ArrayList<>();
            if (types != null) {
                for (String t : types) {
                    for (String one : t.split(",")) {
                        one = one.trim();
                        if (one.contains("/")) mimes.add(one);
                    }
                }
            }
            if (mimes.size() > 1) {
                i.setType("*/*");
                i.putExtra(Intent.EXTRA_MIME_TYPES, mimes.toArray(new String[0]));
            }
            if (p.getMode() == FileChooserParams.MODE_OPEN_MULTIPLE) {
                i.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
            }
            try {
                startActivityForResult(i, REQ_FILE);
                return true;
            } catch (ActivityNotFoundException e) {
                fileCb = null;
                toast("No file picker on this phone");
                return false;
            }
        }

        @Override
        public void onShowCustomView(View view, CustomViewCallback cb) {
            if (customView != null) {
                cb.onCustomViewHidden();
                return;
            }
            customView = view;
            customCb = cb;
            view.setBackgroundColor(Color.BLACK);
            root.addView(view, new FrameLayout.LayoutParams(-1, -1));
            setFullscreen(true);
        }

        @Override
        public void onHideCustomView() {
            exitVideo();
        }

        @Override
        public Bitmap getDefaultVideoPoster() {
            // Without this Android draws a grey play icon before X's own poster loads.
            return Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
        }

        /** X opens outside links in a new tab: those go to the phone's browser so the
         *  X page underneath stays where it was. Google and Apple sign-in windows open
         *  on top of X instead, like a browser pop-up, so they can hand the sign-in
         *  back to the X page that opened them. */
        @Override
        public boolean onCreateWindow(WebView v, boolean dialog, boolean gesture, android.os.Message msg) {
            WebView w = makePopup(true);
            WebView.WebViewTransport t = (WebView.WebViewTransport) msg.obj;
            t.setWebView(w);
            msg.sendToTarget();
            return true;
        }

        @Override
        public void onCloseWindow(WebView w) {
            if (w == popup) closePopup();
        }

        @Override
        public void onPermissionRequest(PermissionRequest r) {
            r.deny();
        }
    }

    private class Bridge {
        @JavascriptInterface
        public void theme(final String c) {
            ui.post(new Runnable() {
                public void run() {
                    applyThemeColor(c);
                }
            });
        }

        @JavascriptInterface
        public void unread(final String n) {
            ui.post(new Runnable() {
                public void run() {
                    onUnread(n);
                }
            });
        }

        @JavascriptInterface
        public void share(final String json) {
            ui.post(new Runnable() {
                public void run() {
                    nativeShare(json);
                }
            });
        }

        @JavascriptInterface
        public void copy(final String text) {
            ui.post(new Runnable() {
                public void run() {
                    ClipboardManager cm = (ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("X", text));
                    toast("Copied");
                }
            });
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        if (req == REQ_FILE && fileCb != null) {
            Uri[] out = null;
            if (res == RESULT_OK && data != null) {
                ClipData clip = data.getClipData();
                if (clip != null && clip.getItemCount() > 0) {
                    out = new Uri[clip.getItemCount()];
                    for (int i = 0; i < out.length; i++) out[i] = clip.getItemAt(i).getUri();
                } else if (data.getData() != null) {
                    out = new Uri[]{data.getData()};
                }
            }
            fileCb.onReceiveValue(out);
            fileCb = null;
            return;
        }
        super.onActivityResult(req, res, data);
    }

    // ------------------------------------------------------------------ links

    private static boolean is(String host, String domain) {
        return host.equals(domain) || host.endsWith("." + domain);
    }

    /** x.com and the old twitter.com addresses. */
    static boolean isX(Uri u) {
        String h = u.getHost();
        String s = u.getScheme();
        if (h == null || !("https".equals(s) || "http".equals(s))) return false;
        return is(h, "x.com") || is(h, "twitter.com");
    }

    /** Pages that stay inside the app: X itself, its media, and sign-in pages. Everything else,
     *  including X's t.co link shortener, opens in the phone's browser. */
    static boolean isInternal(Uri u) {
        String s = u.getScheme();
        String h = u.getHost();
        if (h == null || !("https".equals(s) || "http".equals(s))) return false;
        return isX(u) || is(h, "twimg.com") || is(h, "periscope.tv") || is(h, "pscp.tv")
                || is(h, "arkoselabs.com");
    }

    /** Google and Apple pages used while signing in with them. */
    static boolean isSignIn(Uri u) {
        String h = u.getHost();
        String s = u.getScheme();
        if (h == null || !("https".equals(s) || "http".equals(s))) return false;
        return h.matches("(.+\\.)?google(\\.[a-z]{2,3}){1,2}") || h.equals("accounts.youtube.com")
                || is(h, "gstatic.com") || is(h, "googleusercontent.com")
                || h.equals("appleid.apple.com") || h.equals("idmsa.apple.com") || is(h, "cdn-apple.com");
    }

    /** twitter.com, mobile.x.com and www.x.com all become https://x.com. */
    static Uri normalize(Uri u) {
        if (!isX(u)) return u;
        String h = u.getHost();
        if (h.equals("twitter.com") || h.equals("www.twitter.com") || h.equals("mobile.twitter.com")
                || h.equals("www.x.com") || h.equals("mobile.x.com") || "http".equals(u.getScheme())) {
            return u.buildUpon().scheme("https").authority("x.com").build();
        }
        return u;
    }

    /** Returns true when the app handled the link itself (so the page should not load it). */
    private boolean route(Uri u) {
        String s = u.getScheme();
        if (s == null) return false;
        if ("http".equals(s) || "https".equals(s)) {
            if ("accounts.google.com".equals(u.getHost()) || "appleid.apple.com".equals(u.getHost())) {
                // X's "Sign in with Google" can also move the whole page to Google.
                WebView w = makePopup(false);
                PopupClient c = (PopupClient) w.getTag();
                c.decided = true;
                showPopup(w);
                w.loadUrl(u.toString());
                return true;
            }
            if (isInternal(u)) {
                Uri n = normalize(u);
                if (!n.equals(u)) {
                    web.loadUrl(n.toString());
                    return true;
                }
                return false;
            }
            openExternal(u);
            return true;
        }
        if ("intent".equals(s)) {
            try {
                Intent i = Intent.parseUri(u.toString(), Intent.URI_INTENT_SCHEME);
                i.addCategory(Intent.CATEGORY_BROWSABLE);
                i.setComponent(null);
                i.setSelector(null);
                try {
                    startActivity(i);
                } catch (ActivityNotFoundException e) {
                    String fb = i.getStringExtra("browser_fallback_url");
                    if (fb != null) route(Uri.parse(fb));
                }
            } catch (Exception ignored) {
            }
            return true;
        }
        if ("twitter".equals(s)) return true; // the official app's links; stay here
        if ("mailto".equals(s) || "tel".equals(s) || "sms".equals(s) || "market".equals(s)) {
            openExternal(u);
            return true;
        }
        return false;
    }

    private void openExternal(Uri u) {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, u);
            i.addCategory(Intent.CATEGORY_BROWSABLE);
            startActivity(i);
        } catch (ActivityNotFoundException e) {
            toast("No app can open this link");
        }
    }

    private String urlFrom(Intent i) {
        if (i != null) {
            Uri u = i.getData();
            if (u != null && isX(u)) return normalize(u).toString();
        }
        return HOME;
    }

    /** Text shared from another app opens a new post with that text. */
    private boolean handleShared(Intent i) {
        if (i == null || !Intent.ACTION_SEND.equals(i.getAction())) return false;
        String text = i.getStringExtra(Intent.EXTRA_TEXT);
        i.setAction(Intent.ACTION_MAIN);
        if (text == null || text.trim().isEmpty()) return true;
        String subject = i.getStringExtra(Intent.EXTRA_SUBJECT);
        if (subject != null && !subject.trim().isEmpty() && !text.contains(subject)) text = subject.trim() + "\n" + text;
        web.loadUrl("https://x.com/intent/post?text=" + Uri.encode(text.trim()));
        return true;
    }

    private void download(String url, String ua, String cd, String mime) {
        if (!URLUtil.isNetworkUrl(url)) {
            toast("This download type isn't supported here");
            return;
        }
        try {
            String name = URLUtil.guessFileName(url, cd, mime);
            DownloadManager.Request r = new DownloadManager.Request(Uri.parse(url));
            String c = CookieManager.getInstance().getCookie(url);
            if (c != null) r.addRequestHeader("Cookie", c);
            r.addRequestHeader("User-Agent", ua);
            r.setMimeType(mime);
            r.setTitle(name);
            r.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
            r.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, name);
            ((DownloadManager) getSystemService(DOWNLOAD_SERVICE)).enqueue(r);
            toast("Downloading " + name);
        } catch (Exception e) {
            toast("Download failed");
        }
    }

    private void nativeShare(String json) {
        String text, title;
        try {
            JSONObject o = new JSONObject(json);
            text = (o.optString("text") + " " + o.optString("url")).trim();
            title = o.optString("title");
        } catch (Exception e) {
            toast("Couldn't share");
            return;
        }
        if (text.isEmpty()) text = title;
        if (text.isEmpty() && web != null) text = web.getUrl();
        Intent i = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, text);
        if (!title.isEmpty()) i.putExtra(Intent.EXTRA_SUBJECT, title);
        try {
            startActivity(Intent.createChooser(i, null));
        } catch (ActivityNotFoundException e) {
            toast("No app to share with");
        }
    }

    // ------------------------------------------------------------------ sign-in window

    /** The phone's Chrome identity without the "in-app web view" marks, which Google
     *  uses to refuse sign-in inside apps. Used only by the sign-in window. */
    private String browserUA() {
        String ua = WebSettings.getDefaultUserAgent(this);
        return ua.replace("; wv)", ")").replaceAll("Version/[0-9.]+ ", "");
    }

    private class PopupClient extends WebViewClient {
        final boolean opener;
        boolean decided;

        PopupClient(boolean opener) {
            this.opener = opener;
        }

        /** Returns true when the address was handled outside this window. */
        boolean handle(WebView w, Uri u) {
            String s = u.getScheme();
            if (s == null || s.equals("about") || s.equals("data") || s.equals("blob") || s.equals("javascript")) {
                return false;
            }
            if (isSignIn(u)) {
                if (!decided) {
                    decided = true;
                    showPopup(w);
                }
                return false;
            }
            if (isX(u)) {
                if (decided && opener) return false; // part of the hand-back to X
                if (popup == w) closePopup();
                else discard(w);
                if (web != null) web.loadUrl(normalize(u).toString());
                return true;
            }
            // An ordinary outside link that X opened in a new tab.
            if (popup == w) closePopup();
            else discard(w);
            if (!route(u)) openExternal(u);
            return true;
        }

        @Override
        public boolean shouldOverrideUrlLoading(WebView w, WebResourceRequest r) {
            if (!r.isForMainFrame()) return false;
            return handle(w, r.getUrl());
        }

        @Override
        public void onPageStarted(WebView w, String url, Bitmap f) {
            if (!decided && url != null && handle(w, Uri.parse(url))) w.stopLoading();
        }
    }

    private WebView makePopup(boolean opener) {
        WebView w = new WebView(this);
        w.setBackgroundColor(Color.WHITE);
        WebSettings s = w.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setSupportMultipleWindows(false);
        s.setSupportZoom(false);
        s.setUseWideViewPort(true);
        s.setLoadWithOverviewMode(true);
        s.setAllowFileAccess(false);
        s.setTextZoom(textZoom());
        s.setUserAgentString(browserUA());
        CookieManager.getInstance().setAcceptThirdPartyCookies(w, true);
        PopupClient c = new PopupClient(opener);
        w.setTag(c);
        w.setWebViewClient(c);
        w.setWebChromeClient(new WebChromeClient() {
            @Override
            public void onCloseWindow(WebView v) {
                if (v == popup) closePopup();
            }
        });
        return w;
    }

    private void showPopup(WebView w) {
        if (popup == w) return;
        if (popup != null) closePopup();
        popup = w;
        root.addView(w, new FrameLayout.LayoutParams(-1, -1));
        bar.bringToFront();
        w.requestFocus();
    }

    private void closePopup() {
        final WebView w = popup;
        if (w == null) return;
        popup = null;
        root.removeView(w);
        discard(w);
        if (web != null) web.requestFocus();
    }

    private void discard(final WebView w) {
        ui.post(new Runnable() {
            public void run() {
                w.destroy();
            }
        });
    }

    // ------------------------------------------------------------------ back & keys

    @Override
    public boolean onKeyDown(int code, KeyEvent e) {
        if (code == KeyEvent.KEYCODE_BACK) {
            e.startTracking();
            return true;
        }
        if (code == KeyEvent.KEYCODE_MENU) {
            showMenu();
            return true;
        }
        return super.onKeyDown(code, e);
    }

    @Override
    public boolean onKeyLongPress(int code, KeyEvent e) {
        if (code == KeyEvent.KEYCODE_BACK) {
            longBack = true;
            root.performHapticFeedback(0);
            showMenu();
            return true;
        }
        return super.onKeyLongPress(code, e);
    }

    @Override
    public boolean onKeyUp(int code, KeyEvent e) {
        if (code == KeyEvent.KEYCODE_BACK) {
            if (longBack) {
                longBack = false;
            } else if (e.isTracking() && !e.isCanceled()) {
                goBack();
            }
            return true;
        }
        return super.onKeyUp(code, e);
    }

    /** Back closes full-screen video, then an open X menu or popup, then goes back a page. */
    private void goBack() {
        if (customView != null) {
            exitVideo();
            return;
        }
        if (popup != null) {
            if (popup.canGoBack()) popup.goBack();
            else closePopup();
            return;
        }
        if (web == null) {
            moveTaskToBack(true);
            return;
        }
        if (errorView.getVisibility() == View.VISIBLE) {
            historyBack();
            return;
        }
        final long now = System.currentTimeMillis();
        if (now - lastEscAt < 1500) {
            // The popup didn't close on the last press; go back a page instead.
            lastEscAt = 0;
            historyBack();
            return;
        }
        web.evaluateJavascript("window.__xqClose?window.__xqClose():false", new ValueCallback<String>() {
            public void onReceiveValue(String r) {
                if ("true".equals(r)) {
                    lastEscAt = now;
                    ui.postDelayed(new Runnable() {
                        public void run() {
                            lastEscAt = 0;
                        }
                    }, 1500);
                } else {
                    historyBack();
                }
            }
        });
    }

    private void historyBack() {
        if (web != null && web.canGoBack()) {
            errorView.setVisibility(View.GONE);
            web.goBack();
        } else {
            moveTaskToBack(true); // keep the page loaded instead of closing
        }
    }

    // ------------------------------------------------------------------ menu

    private interface Act {
        void run();
    }

    private String check(String key, boolean def) {
        return (prefs.getBoolean(key, def) ? "✓ " : "    ");
    }

    private void showMenu() {
        final List<String> labels = new ArrayList<>();
        final List<Act> acts = new ArrayList<>();
        add(labels, acts, "Go to…", new Act() {
            public void run() {
                showGoTo();
            }
        });
        add(labels, acts, "Reload", new Act() {
            public void run() {
                retry();
            }
        });
        add(labels, acts, "Copy link to this page", new Act() {
            public void run() {
                if (web == null || web.getUrl() == null) return;
                ClipboardManager cm = (ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
                cm.setPrimaryClip(ClipData.newPlainText("Link", web.getUrl()));
                toast("Link copied");
            }
        });
        add(labels, acts, "Share this page", new Act() {
            public void run() {
                if (web != null) nativeShare("{\"url\":" + JSONObject.quote(String.valueOf(web.getUrl())) + "}");
            }
        });
        add(labels, acts, "Text size…", new Act() {
            public void run() {
                pickText();
            }
        });
        add(labels, acts, "Layout width…", new Act() {
            public void run() {
                pickWidth();
            }
        });
        add(labels, acts, check("smooth", true) + "Smooth mode (no blur, lighter drawing)", new Act() {
            public void run() {
                toggle("smooth", true);
                inject();
            }
        });
        add(labels, acts, check("autoplay", false) + "Autoplay videos", new Act() {
            public void run() {
                toggle("autoplay", false);
                if (web != null) {
                    web.getSettings().setMediaPlaybackRequiresUserGesture(!prefs.getBoolean("autoplay", false));
                    web.reload();
                }
            }
        });
        add(labels, acts, check("keep", true) + "Keep loaded in background", new Act() {
            public void run() {
                toggle("keep", true);
                updateKeepAlive();
            }
        });
        add(labels, acts, check("alerts", true) + "Alert me about new notifications", new Act() {
            public void run() {
                toggle("alerts", true);
                if (prefs.getBoolean("alerts", true) && !prefs.getBoolean("keep", true)) {
                    toast("Alerts also need \"Keep loaded in background\"");
                }
            }
        });
        add(labels, acts, check("block", true) + "Block ads trackers (faster)", new Act() {
            public void run() {
                toggle("block", true);
                blockTrackers = prefs.getBoolean("block", true);
            }
        });
        add(labels, acts, "Keyboard: " + (prefs.getBoolean("pan", true)
                ? "lift page above keyboard (current)" : "shrink page (current)"), new Act() {
            public void run() {
                toggle("pan", true);
                applyKeyboardMode();
                toast(prefs.getBoolean("pan", true) ? "Keyboard lifts the page" : "Keyboard shrinks the page");
            }
        });
        add(labels, acts, "Open in browser", new Act() {
            public void run() {
                if (web != null && web.getUrl() != null) openExternal(Uri.parse(web.getUrl()));
            }
        });
        add(labels, acts, "Copy page layout (send to Claude to fix a page)", new Act() {
            public void run() {
                copyLayout();
            }
        });
        add(labels, acts, "Clear cache (keeps you signed in)", new Act() {
            public void run() {
                if (web != null) {
                    web.clearCache(true);
                    web.reload();
                }
                toast("Cache cleared");
            }
        });
        add(labels, acts, "Sign out and reset site data…", new Act() {
            public void run() {
                confirmReset();
            }
        });
        add(labels, acts, "About / WebView version", new Act() {
            public void run() {
                showAbout();
            }
        });
        add(labels, acts, "Quit", new Act() {
            public void run() {
                stopService(new Intent(MainActivity.this, KeepAlive.class));
                finishAndRemoveTask();
            }
        });
        new AlertDialog.Builder(this)
                .setItems(labels.toArray(new String[0]), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        acts.get(which).run();
                    }
                }).show();
    }

    private static void add(List<String> labels, List<Act> acts, String label, Act a) {
        labels.add(label);
        acts.add(a);
    }

    private void toggle(String key, boolean def) {
        prefs.edit().putBoolean(key, !prefs.getBoolean(key, def)).apply();
    }

    private void showGoTo() {
        final EditText in = new EditText(this);
        in.setHint("@name, x.com link, or search words");
        in.setSingleLine(true);
        in.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        in.setImeOptions(EditorInfo.IME_ACTION_GO);
        final AlertDialog dlg = new AlertDialog.Builder(this).setTitle("Go to").setView(in)
                .setPositiveButton("Go", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        goTo(in.getText().toString());
                    }
                }).setNegativeButton("Cancel", null).create();
        in.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            public boolean onEditorAction(TextView v, int id, KeyEvent e) {
                goTo(in.getText().toString());
                dlg.dismiss();
                return true;
            }
        });
        dlg.show();
        in.requestFocus();
    }

    private void goTo(String raw) {
        String t = raw.trim();
        if (t.isEmpty() || web == null) return;
        String url;
        if (t.matches("@?[A-Za-z0-9_]{1,15}") && t.startsWith("@")) {
            url = "https://x.com/" + t.substring(1);
        } else if (t.startsWith("http://") || t.startsWith("https://")) {
            url = t;
        } else if (t.matches("(?i)(www\\.|mobile\\.)?(x|twitter)\\.com(/.*)?")) {
            url = "https://" + t;
        } else if (t.startsWith("/")) {
            url = "https://x.com" + t;
        } else {
            url = "https://x.com/search?q=" + Uri.encode(t);
        }
        Uri u = Uri.parse(url);
        if (isInternal(u)) web.loadUrl(normalize(u).toString());
        else openExternal(u);
    }

    private void pickText() {
        final String[] labels = new String[TEXT.length];
        int cur = prefs.getInt("zoom2", 100), sel = 0;
        for (int i = 0; i < TEXT.length; i++) {
            labels[i] = TEXT[i] == 0 ? "Follow phone's font size (" + systemTextZoom() + "%)"
                    : TEXT[i] + "%" + (TEXT[i] == 100 ? " (X's normal size, recommended)" : "");
            if (TEXT[i] == cur) sel = i;
        }
        new AlertDialog.Builder(this).setTitle("Text size")
                .setSingleChoiceItems(labels, sel, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        prefs.edit().putInt("zoom2", TEXT[which]).apply();
                        applySettings();
                        d.dismiss();
                    }
                }).show();
    }

    private void pickWidth() {
        int cur = prefs.getInt("w", 0), sel = 0;
        for (int i = 0; i < WIDTHS.length; i++) if (WIDTHS[i] == cur) sel = i;
        new AlertDialog.Builder(this).setTitle("Layout width")
                .setSingleChoiceItems(WIDTH_LABELS, sel, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        prefs.edit().putInt("w", WIDTHS[which]).apply();
                        applySettings();
                        d.dismiss();
                    }
                }).show();
    }

    private int systemTextZoom() {
        return Math.round(getResources().getConfiguration().fontScale * 100);
    }

    private int textZoom() {
        int z = prefs.getInt("zoom2", 100);
        return z == 0 ? systemTextZoom() : z;
    }

    private void copyLayout() {
        if (web == null) return;
        web.evaluateJavascript(outlineJs, new ValueCallback<String>() {
            public void onReceiveValue(String v) {
                String text;
                try {
                    text = String.valueOf(new org.json.JSONTokener(v).nextValue());
                } catch (Exception e) {
                    text = String.valueOf(v);
                }
                ClipboardManager cm = (ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
                cm.setPrimaryClip(ClipData.newPlainText("Page layout", "Page layout from X app " + text));
                toast("Page layout copied. Paste it into your chat with Claude.");
            }
        });
    }

    private void confirmReset() {
        new AlertDialog.Builder(this).setTitle("Sign out and reset?")
                .setMessage("This signs you out of X in this app and clears its saved site data. "
                        + "Use it if sign-in or a security check is stuck.")
                .setPositiveButton("Reset", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        CookieManager.getInstance().removeAllCookies(null);
                        CookieManager.getInstance().flush();
                        WebStorage.getInstance().deleteAllData();
                        if (web != null) {
                            web.clearCache(true);
                            web.clearHistory();
                            web.loadUrl(HOME);
                        }
                    }
                }).setNegativeButton("Cancel", null).show();
    }

    private void showAbout() {
        new AlertDialog.Builder(this).setTitle("X app " + VERSION)
                .setMessage("WebView: " + webViewInfo() + "\n\nUser agent:\n"
                        + (web != null ? web.getSettings().getUserAgentString() : "?"))
                .setPositiveButton("OK", null).show();
    }

    // ------------------------------------------------------------------ keyboard

    private void applyKeyboardMode() {
        boolean pan = prefs.getBoolean("pan", true);
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            getWindow().setSoftInputMode(0x10 | 0x01); // adjustResize | stateUnchanged
            root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
                public WindowInsets onApplyWindowInsets(View v, WindowInsets in) {
                    android.graphics.Insets sys = in.getInsets(WindowInsets.Type.systemBars());
                    android.graphics.Insets ime = in.getInsets(WindowInsets.Type.ime());
                    boolean pan = prefs.getBoolean("pan", true);
                    int bottom = customView != null ? 0 : sys.bottom;
                    if (!pan) bottom = Math.max(bottom, ime.bottom);
                    if (customView != null) v.setPadding(0, 0, 0, 0);
                    else v.setPadding(sys.left, sys.top, sys.right, bottom);
                    liftFor(pan ? Math.max(0, ime.bottom - sys.bottom) : 0);
                    return WindowInsets.CONSUMED;
                }
            });
            root.requestApplyInsets();
        } else {
            getWindow().setSoftInputMode((pan ? 0x20 : 0x10) | 0x01);
        }
    }

    private static final String FOCUS_JS = "(function(){var e=document.activeElement;"
            + "while(e&&e.shadowRoot&&e.shadowRoot.activeElement)e=e.shadowRoot.activeElement;"
            + "if(!e||e===document.body||e===document.documentElement)return -1;"
            + "var r=e.getBoundingClientRect(),v=window.visualViewport,k=v?v.scale:1,o=v?v.offsetTop:0;"
            + "return Math.round((Math.min(r.bottom,innerHeight)-o)*k*devicePixelRatio);})()";

    /** Lifts the page just enough that the text box being typed in sits above the keyboard. */
    private void liftFor(final int lift) {
        imeLift = lift;
        if (web == null) return;
        if (lift == 0) {
            setLift(0);
            return;
        }
        final WebView w = web;
        w.evaluateJavascript(FOCUS_JS, new ValueCallback<String>() {
            public void onReceiveValue(String v) {
                if (imeLift != lift) return;
                int bottom;
                try {
                    bottom = Integer.parseInt(v == null ? "-1" : v.replace("\"", ""));
                } catch (Exception e) {
                    bottom = -1;
                }
                int visible = w.getHeight() - lift;
                int need = bottom >= 0 ? bottom + dp(8) - visible : lift;
                setLift(Math.max(0, Math.min(lift, need)));
            }
        });
    }

    private void setLift(int px) {
        if (web != null) web.setTranslationY(-px);
    }

    // ------------------------------------------------------------------ video

    private void setFullscreen(boolean on) {
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController c = getWindow().getInsetsController();
            if (c != null) {
                if (on) {
                    c.hide(WindowInsets.Type.systemBars());
                    c.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                } else {
                    c.show(WindowInsets.Type.systemBars());
                }
            }
            root.requestApplyInsets();
        } else {
            getWindow().getDecorView().setSystemUiVisibility(on ? 0x1706 : 0); // immersive sticky
        }
        setRequestedOrientation(on ? ActivityInfo.SCREEN_ORIENTATION_SENSOR
                : ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED);
    }

    private void exitVideo() {
        if (customView == null) return;
        root.removeView(customView);
        customView = null;
        setFullscreen(false);
        if (customCb != null) {
            customCb.onCustomViewHidden();
            customCb = null;
        }
    }

    // ------------------------------------------------------------------ alerts

    private boolean alertsOn() {
        return prefs.getBoolean("alerts", true) && prefs.getBoolean("keep", true);
    }

    private final Runnable unreadPoll = new Runnable() {
        public void run() {
            if (!paused || web == null || !alertsOn()) return;
            web.evaluateJavascript("window.__xqUnread?window.__xqUnread():-1", new ValueCallback<String>() {
                public void onReceiveValue(String v) {
                    onUnread(v);
                }
            });
            ui.postDelayed(this, 60000);
        }
    };

    private void onUnread(String v) {
        int n;
        try {
            n = Integer.parseInt(v == null ? "-1" : v.replace("\"", "").trim());
        } catch (Exception e) {
            return;
        }
        if (n < 0) return;
        unread = n;
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        if (!paused) {
            notified = n;
            return;
        }
        if (n == 0) {
            notified = 0;
            nm.cancel(ALERT_ID);
            return;
        }
        if (n <= notified || !alertsOn()) return;
        notified = n;
        NotificationChannel ch = new NotificationChannel("alerts", "New notifications", NotificationManager.IMPORTANCE_DEFAULT);
        nm.createNotificationChannel(ch);
        Intent open = new Intent(this, MainActivity.class).setAction(Intent.ACTION_VIEW)
                .setData(Uri.parse("https://x.com/notifications"));
        PendingIntent pi = PendingIntent.getActivity(this, 1, open,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        Notification note = new Notification.Builder(this, "alerts")
                .setSmallIcon(ICON)
                .setContentTitle(n == 1 ? "1 new notification on X" : n + " new notifications on X")
                .setContentText("Tap to open")
                .setNumber(n)
                .setAutoCancel(true)
                .setContentIntent(pi)
                .build();
        try {
            nm.notify(ALERT_ID, note);
        } catch (SecurityException ignored) {
        }
    }

    private void updateKeepAlive() {
        Intent i = new Intent(this, KeepAlive.class);
        try {
            if (prefs.getBoolean("keep", true)) startForegroundService(i);
            else stopService(i);
        } catch (Exception ignored) {
        }
    }

    // ------------------------------------------------------------------ network & errors

    private void registerNetwork() {
        ConnectivityManager cm = (ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE);
        NetworkCapabilities nc = cm.getNetworkCapabilities(cm.getActiveNetwork());
        online = nc != null && nc.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET);
        updatePill();
        netCb = new ConnectivityManager.NetworkCallback() {
            public void onAvailable(Network n) {
                ui.post(new Runnable() {
                    public void run() {
                        setOnline(true);
                    }
                });
            }

            public void onLost(Network n) {
                ui.postDelayed(goOffline, 1500);
            }
        };
        try {
            cm.registerDefaultNetworkCallback(netCb);
        } catch (Exception e) {
            netCb = null;
        }
    }

    private final Runnable goOffline = new Runnable() {
        public void run() {
            ConnectivityManager cm = (ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE);
            if (cm.getActiveNetwork() == null) setOnline(false);
        }
    };

    private void setOnline(boolean on) {
        ui.removeCallbacks(goOffline);
        boolean was = online;
        online = on;
        if (web != null) web.setNetworkAvailable(on);
        updatePill();
        if (on && !was && errorView.getVisibility() == View.VISIBLE) retry();
    }

    private void showError(String url) {
        lastUrl = url;
        bar.setVisibility(View.GONE);
        errorView.setText(online ? "Can't reach x.com\n\nTap or press OK to retry"
                : "You're offline\n\nThe page will load when you're back online");
        errorView.setVisibility(View.VISIBLE);
        errorView.requestFocus();
    }

    private void retry() {
        errorView.setVisibility(View.GONE);
        if (web == null) return;
        String u = web.getUrl();
        if (u == null || u.startsWith("about:") || u.startsWith("data:")) web.loadUrl(lastUrl);
        else web.reload();
    }

    private void buildPill() {
        pill = new TextView(this);
        pill.setTextSize(13);
        pill.setTextColor(Color.WHITE);
        pill.setPadding(dp(12), dp(5), dp(12), dp(5));
        GradientDrawable g = new GradientDrawable();
        g.setColor(0xE0202327);
        g.setCornerRadius(dp(14));
        pill.setBackground(g);
        pill.setText("Offline");
        pill.setVisibility(View.GONE);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        lp.topMargin = dp(6);
        root.addView(pill, lp);
    }

    private void updatePill() {
        if (pill != null) pill.setVisibility(online ? View.GONE : View.VISIBLE);
    }

    // ------------------------------------------------------------------ look

    private boolean isNight() {
        return (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
    }

    private int bgColor() {
        return isNight() ? Color.BLACK : Color.WHITE;
    }

    /** Status and navigation bars take X's background colour (Light, Dim or Lights out). */
    private void applyThemeColor(String css) {
        Matcher m = Pattern.compile("(\\d+),\\s*(\\d+),\\s*(\\d+)").matcher(css == null ? "" : css);
        if (!m.find()) return;
        int r = Integer.parseInt(m.group(1)), g = Integer.parseInt(m.group(2)), b = Integer.parseInt(m.group(3));
        int c = Color.rgb(r, g, b);
        setBars(c);
        root.setBackgroundColor(c);
        errorView.setBackgroundColor(c);
        boolean light = r * 0.299 + g * 0.587 + b * 0.114 > 150;
        errorView.setTextColor(light ? 0xFF0F1419 : 0xFFE7E9EA);
        prefs.edit().putInt("barColor", c).apply();
    }

    private void setBars(int c) {
        getWindow().setStatusBarColor(c);
        getWindow().setNavigationBarColor(c);
        boolean light = Color.red(c) * 0.299 + Color.green(c) * 0.587 + Color.blue(c) * 0.114 > 150;
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController ic = getWindow().getInsetsController();
            if (ic != null) {
                int f = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                        | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                ic.setSystemBarsAppearance(light ? f : 0, f);
            }
        } else {
            View d = getWindow().getDecorView();
            int f = d.getSystemUiVisibility() & ~(0x2000 | 0x10);
            if (light) f |= 0x2000 | 0x10;
            d.setSystemUiVisibility(f);
        }
    }

    // ------------------------------------------------------------------ WebView check

    private void checkWebView() {
        int v = webViewMajor();
        if (v >= 0 && v < MIN_WEBVIEW && prefs.getInt("warnedWv", 0) != v) {
            prefs.edit().putInt("warnedWv", v).apply();
            final PackageInfo p = WebView.getCurrentWebViewPackage();
            new AlertDialog.Builder(this).setTitle("WebView is too old")
                    .setMessage("This phone's web engine is version " + v + ". x.com needs version "
                            + MIN_WEBVIEW + " or newer, so pages can load slowly or break.\n\n"
                            + "Update \"Android System WebView\" (or Chrome), then reopen this app.\n\n" + webViewInfo())
                    .setPositiveButton("Update", new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface d, int w) {
                            String pkg = p != null ? p.packageName : "com.google.android.webview";
                            try {
                                startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=" + pkg)));
                            } catch (ActivityNotFoundException e) {
                                openExternal(Uri.parse("https://play.google.com/store/apps/details?id=" + pkg));
                            }
                        }
                    }).setNegativeButton("Later", null).show();
        }
    }

    private String webViewInfo() {
        PackageInfo p = WebView.getCurrentWebViewPackage();
        return p != null ? p.packageName + " " + p.versionName : "unknown";
    }

    private int webViewMajor() {
        PackageInfo p = WebView.getCurrentWebViewPackage();
        try {
            return p != null && p.versionName != null ? Integer.parseInt(p.versionName.split("\\.")[0]) : -1;
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    // ------------------------------------------------------------------ helpers

    private String asset(String name) {
        try {
            InputStream in = getAssets().open(name);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            in.close();
            return out.toString("UTF-8");
        } catch (Exception e) {
            return "";
        }
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }
}
