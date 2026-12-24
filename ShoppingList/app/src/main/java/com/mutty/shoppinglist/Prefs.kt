package com.mutty.shoppinglist

import android.content.Context
import android.content.SharedPreferences

class Prefs(context: Context) {
    private val sp: SharedPreferences = context.applicationContext.getSharedPreferences("prefs", Context.MODE_PRIVATE)

    enum class Theme { DARK, LIGHT, CONTRAST }
    enum class CheckedMode { MOVE_TO_CART, KEEP_IN_PLACE }

    var lastListId: Long
        get() = sp.getLong("last_list", -1)
        set(v) = sp.edit().putLong("last_list", v).apply()

    /** Extra text size on top of the phone's own font size setting. */
    var textScale: Float
        get() = sp.getFloat("text_scale", 1.0f)
        set(v) = sp.edit().putFloat("text_scale", v).apply()

    var theme: Theme
        get() = runCatching { Theme.valueOf(sp.getString("theme", Theme.DARK.name)!!) }.getOrDefault(Theme.DARK)
        set(v) = sp.edit().putString("theme", v.name).apply()

    var checkedMode: CheckedMode
        get() = runCatching { CheckedMode.valueOf(sp.getString("checked_mode", CheckedMode.MOVE_TO_CART.name)!!) }
            .getOrDefault(CheckedMode.MOVE_TO_CART)
        set(v) = sp.edit().putString("checked_mode", v.name).apply()

    var groupByCategory: Boolean
        get() = sp.getBoolean("group", true)
        set(v) = sp.edit().putBoolean("group", v).apply()

    var keepScreenOn: Boolean
        get() = sp.getBoolean("screen_on", false)
        set(v) = sp.edit().putBoolean("screen_on", v).apply()

    var cartCollapsed: Boolean
        get() = sp.getBoolean("cart_collapsed", false)
        set(v) = sp.edit().putBoolean("cart_collapsed", v).apply()

    var showPrices: Boolean
        get() = sp.getBoolean("show_prices", true)
        set(v) = sp.edit().putBoolean("show_prices", v).apply()

    var newItemsOnTop: Boolean
        get() = sp.getBoolean("new_on_top", false)
        set(v) = sp.edit().putBoolean("new_on_top", v).apply()

    var vibrate: Boolean
        get() = sp.getBoolean("vibrate", true)
        set(v) = sp.edit().putBoolean("vibrate", v).apply()

    var seenHelp: Boolean
        get() = sp.getBoolean("seen_help", false)
        set(v) = sp.edit().putBoolean("seen_help", v).apply()

    /** The bottom "Suggestions" section starts collapsed. */
    var suggestionsOpen: Boolean
        get() = sp.getBoolean("suggestions_open", false)
        set(v) = sp.edit().putBoolean("suggestions_open", v).apply()

    /** Key of the first row on screen (such as "i:12"), so the place survives row changes between versions. */
    fun scrollKeyFor(listId: Long): String? = sp.getString("scroll_key_$listId", null)
    fun setScrollKeyFor(listId: Long, key: String?, offset: Int) =
        sp.edit().putString("scroll_key_$listId", key).putInt("scroll_off_$listId", offset).apply()
    fun scrollOffsetFor(listId: Long): Int = sp.getInt("scroll_off_$listId", 0)

    fun scrollFor(listId: Long): Int = sp.getInt("scroll_$listId", 0)
    fun setScrollFor(listId: Long, pos: Int) = sp.edit().putInt("scroll_$listId", pos).apply()
}
