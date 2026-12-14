package com.mutty.shoppinglist

/** Hands a deletion made on another screen back to the list screen so it can offer Undo. */
object UndoStore {
    private var pending: Pair<String, List<Item>>? = null
    fun put(message: String, items: List<Item>) { pending = message to items }
    fun take(): Pair<String, List<Item>>? = pending.also { pending = null }
}
