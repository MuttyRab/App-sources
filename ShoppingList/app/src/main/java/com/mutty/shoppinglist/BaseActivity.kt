package com.mutty.shoppinglist

import android.content.Context
import android.content.res.Configuration
import android.os.Bundle
import android.text.InputType
import android.view.KeyEvent
import android.view.View
import android.view.WindowManager
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.EditText
import android.widget.FrameLayout
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity

/** Applies the chosen theme and the extra text size to every screen. */
open class BaseActivity : AppCompatActivity() {
    lateinit var prefs: Prefs
    lateinit var db: Db
    private var appliedTheme: Prefs.Theme? = null
    private var appliedScale = 1f

    override fun attachBaseContext(newBase: Context) {
        val p = Prefs(newBase)
        val cfg = Configuration(newBase.resources.configuration)
        cfg.fontScale = (cfg.fontScale * p.textScale).coerceAtMost(4f)
        super.attachBaseContext(newBase.createConfigurationContext(cfg))
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        prefs = Prefs(this)
        db = Db.get(this)
        appliedTheme = prefs.theme
        appliedScale = prefs.textScale
        setTheme(themeRes(prefs.theme))
        super.onCreate(savedInstanceState)
    }

    override fun onResume() {
        super.onResume()
        if (prefs.theme != appliedTheme || prefs.textScale != appliedScale) {
            recreate()
            return
        }
        if (prefs.keepScreenOn && keepsScreenOn()) window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        else window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    open fun keepsScreenOn() = false

    fun dp(v: Int): Int = (v * resources.displayMetrics.density + 0.5f).toInt()

    // ---------- Dialog helpers, all keypad friendly ----------

    fun choose(title: String?, options: List<String>, checked: Int = -1, onPick: (Int) -> Unit): AlertDialog {
        val b = AlertDialog.Builder(this)
        if (title != null) b.setTitle(title)
        if (checked >= 0) {
            b.setSingleChoiceItems(options.toTypedArray(), checked) { d, which -> d.dismiss(); onPick(which) }
        } else {
            b.setItems(options.toTypedArray()) { _, which -> onPick(which) }
        }
        return b.show()
    }

    fun confirm(title: String, message: String?, yes: String, onYes: () -> Unit) {
        val b = AlertDialog.Builder(this).setTitle(title)
            .setPositiveButton(yes) { _, _ -> onYes() }
            .setNegativeButton("Cancel", null)
        if (message != null) b.setMessage(message)
        b.show()
    }

    fun prompt(title: String, initial: String, ok: String, numeric: Boolean = false, onOk: (String) -> Unit) {
        val field = EditText(this).apply {
            setText(initial)
            setSelection(text.length)
            setSingleLine(true)
            inputType = if (numeric) InputType.TYPE_CLASS_NUMBER or InputType.TYPE_NUMBER_FLAG_DECIMAL
            else InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
            imeOptions = EditorInfo.IME_ACTION_DONE or EditorInfo.IME_FLAG_NO_EXTRACT_UI
            setBackgroundResource(R.drawable.field_bg)
            setPadding(dp(10), 0, dp(10), 0)
        }
        val box = FrameLayout(this).apply {
            setPadding(dp(14), dp(6), dp(14), 0)
            addView(field)
        }
        val dialog = AlertDialog.Builder(this).setTitle(title).setView(box)
            .setPositiveButton(ok) { _, _ -> onOk(field.text.toString().trim()) }
            .setNegativeButton("Cancel", null)
            .create()
        field.setOnEditorActionListener { _, actionId, ev ->
            if (actionId == EditorInfo.IME_ACTION_DONE ||
                (ev != null && ev.keyCode == KeyEvent.KEYCODE_ENTER && ev.action == KeyEvent.ACTION_DOWN)
            ) {
                dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick(); true
            } else false
        }
        dialog.window?.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE)
        dialog.show()
        field.requestFocus()
    }

    fun hideKeyboard(v: View) {
        (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager).hideSoftInputFromWindow(v.windowToken, 0)
    }

    fun showKeyboard(v: View) {
        v.post {
            (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager).showSoftInput(v, InputMethodManager.SHOW_IMPLICIT)
        }
    }

    companion object {
        fun themeRes(t: Prefs.Theme) = when (t) {
            Prefs.Theme.DARK -> R.style.Theme_SL_Dark
            Prefs.Theme.LIGHT -> R.style.Theme_SL_Light
            Prefs.Theme.CONTRAST -> R.style.Theme_SL_Contrast
        }
    }
}
