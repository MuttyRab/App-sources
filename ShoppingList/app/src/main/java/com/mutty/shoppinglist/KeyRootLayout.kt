package com.mutty.shoppinglist

import android.content.Context
import android.util.AttributeSet
import android.view.KeyEvent
import android.widget.LinearLayout

/**
 * Root of the main screen. It sees keys before the keyboard app does, so a T9 key pressed on the list
 * can move focus into the add box first and then reach the keyboard app as the first letter.
 */
class KeyRootLayout @JvmOverloads constructor(context: Context, attrs: AttributeSet? = null) : LinearLayout(context, attrs) {
    var beforeKeyboard: ((KeyEvent) -> Unit)? = null

    override fun dispatchKeyEventPreIme(event: KeyEvent): Boolean {
        beforeKeyboard?.invoke(event)
        return super.dispatchKeyEventPreIme(event)
    }
}
