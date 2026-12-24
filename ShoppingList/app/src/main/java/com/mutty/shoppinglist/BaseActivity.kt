package com.mutty.shoppinglist

import android.content.Context
import android.content.res.Configuration
import android.os.Bundle
import android.text.InputType
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.util.TypedValue
import android.view.KeyEvent
import android.view.LayoutInflater
import android.view.ViewGroup
import android.widget.BaseAdapter
import android.widget.ImageView
import android.widget.TextView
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
        val light = prefs.theme == Prefs.Theme.LIGHT
        androidx.core.view.WindowCompat.getInsetsController(window, window.decorView).apply {
            isAppearanceLightStatusBars = light
            isAppearanceLightNavigationBars = light
        }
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

    /** A list of choices in the app's own large, keypad-friendly rows. [checked] marks the current value. */
    fun choose(title: String?, options: List<String>, checked: Int = -1, onPick: (Int) -> Unit): AlertDialog {
        val inflater = LayoutInflater.from(this)
        val adapter = object : BaseAdapter() {
            override fun getCount() = options.size
            override fun getItem(position: Int) = options[position]
            override fun getItemId(position: Int) = position.toLong()
            override fun getView(position: Int, convertView: View?, parent: ViewGroup): View {
                val v = convertView ?: inflater.inflate(R.layout.dialog_row, parent, false)
                v.findViewById<TextView>(R.id.label).text = options[position]
                val icon = v.findViewById<ImageView>(R.id.icon)
                if (checked >= 0) {
                    icon.visibility = View.VISIBLE
                    icon.setImageResource(if (position == checked) R.drawable.ic_check_on else R.drawable.ic_check_off)
                    v.contentDescription = options[position] + if (position == checked) ", selected" else ""
                } else icon.visibility = View.GONE
                return v
            }
        }
        val b = AlertDialog.Builder(this)
        if (title != null) b.setTitle(title)
        b.setAdapter(adapter) { _, which -> onPick(which) }
        val d = b.create()
        d.listView?.apply {
            selector = ColorDrawable(Color.TRANSPARENT)
            divider = ColorDrawable(resolveColor(R.attr.slDivider))
            dividerHeight = 1
            itemsCanFocus = false
        }
        d.show()
        d.listView?.let { lv -> if (checked in options.indices) lv.post { lv.setSelection(checked) } }
        return d
    }

    fun resolveColor(attr: Int): Int {
        val tv = TypedValue()
        theme.resolveAttribute(attr, tv, true)
        return tv.data
    }

    fun confirm(title: String, message: String?, yes: String, onYes: () -> Unit) {
        val b = AlertDialog.Builder(this).setTitle(title)
            .setPositiveButton(yes) { _, _ -> onYes() }
            .setNegativeButton("Cancel", null)
        if (message != null) b.setMessage(message)
        b.show()
    }

    /** A message with a single OK, for results that need no choice. */
    fun inform(title: String, message: String?) {
        val b = AlertDialog.Builder(this).setTitle(title).setPositiveButton("OK", null)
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
        field.setOnKeyListener { _, keyCode, ev ->
            if (keyCode == KeyEvent.KEYCODE_DPAD_CENTER) {
                if (ev.action == KeyEvent.ACTION_UP) dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick()
                true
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
