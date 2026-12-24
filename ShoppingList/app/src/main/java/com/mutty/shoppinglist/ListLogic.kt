package com.mutty.shoppinglist

/** Pure functions that turn items into screen rows and back. Kept free of Android so they are easy to test. */
object ListLogic {

    fun categoryOf(item: Item): String = item.category.ifBlank { Categorizer.OTHER }

    fun buildRows(
        items: List<Item>,
        categoryOrder: List<String>,
        group: Boolean,
        moveCheckedToCart: Boolean,
        cartCollapsed: Boolean,
        movingId: Long = -1,
    ): List<Row> {
        val rows = ArrayList<Row>()
        val active = if (moveCheckedToCart) items.filter { !it.checked } else items
        val checked = if (moveCheckedToCart) items.filter { it.checked } else emptyList()

        if (group) {
            val rank = categoryOrder.withIndex().associate { it.value.lowercase() to it.index }
            val groups = active.groupBy { categoryOf(it) }
            val ordered = groups.keys.sortedWith(compareBy<String>({ rank[it.lowercase()] ?: Int.MAX_VALUE }, { it.lowercase() }))
            for (cat in ordered) {
                val list = groups.getValue(cat).sortedWith(compareBy({ it.position }, { it.id }))
                rows += Row.Header(cat, list.size)
                list.forEach { rows += Row.ItemRow(it, it.id == movingId) }
            }
        } else {
            active.sortedWith(compareBy({ it.position }, { it.id })).forEach { rows += Row.ItemRow(it, it.id == movingId) }
        }

        if (checked.isNotEmpty()) {
            rows += Row.Cart(checked.size, cartCollapsed, items.size)
            if (!cartCollapsed) {
                checked.sortedWith(compareByDescending<Item> { it.checkedAt }.thenBy { it.position })
                    .forEach { rows += Row.ItemRow(it) }
            }
        }
        return rows
    }

    /** Index of the "In cart" row, or rows.size when there is none. Items above it can be reordered. */
    fun cartIndex(rows: List<Row>): Int = rows.indexOfFirst { it is Row.Cart || it is Row.Total || it is Row.Note || it is Row.AddPrompt || it is Row.SuggestToggle || it is Row.Suggest }.let { if (it < 0) rows.size else it }

    /** Whether an unchecked item may sit at [to] (after removal from its old index). */
    fun canMoveTo(rows: List<Row>, from: Int, to: Int, group: Boolean): Boolean {
        if (from == to) return false
        val r = rows.getOrNull(from) as? Row.ItemRow ?: return false
        if (r.item.checked && rows.any { it is Row.Cart }) return false
        val limit = cartIndex(rows)
        val first = rows.indexOfFirst { it is Row.Header || it is Row.ItemRow }
        // Never above the first aisle header (or above the "Add item" row).
        val min = if (group && rows.getOrNull(first) is Row.Header) first + 1 else first
        return to in min until limit
    }

    /** Moves a row inside a mutable list. */
    fun move(rows: MutableList<Row>, from: Int, to: Int) {
        val r = rows.removeAt(from)
        rows.add(to, r)
    }

    /**
     * Reads the order (and, when grouped, the aisle) of every active item from the rows as they are on screen.
     * Items are given new positions; an item dragged under another aisle header takes that aisle.
     */
    fun orderFromRows(rows: List<Row>, group: Boolean): List<Item> {
        val out = ArrayList<Item>()
        var current: String? = null
        val limit = cartIndex(rows)
        for (i in 0 until limit) {
            when (val r = rows[i]) {
                is Row.Header -> current = r.category
                is Row.ItemRow -> {
                    val cat = if (group && current != null) {
                        if (categoryOf(r.item).equals(current, true)) r.item.category else current
                    } else r.item.category
                    out += r.item.copy(category = cat, position = out.size)
                }
                else -> {}
            }
        }
        return out
    }

    fun shareText(listName: String, items: List<Item>, categoryOrder: List<String>, group: Boolean, includeChecked: Boolean): String {
        val sb = StringBuilder(listName).append('\n')
        val rows = buildRows(items, categoryOrder, group, moveCheckedToCart = true, cartCollapsed = !includeChecked)
        for (r in rows) {
            when (r) {
                is Row.Header -> sb.append('\n').append(r.category).append('\n')
                is Row.ItemRow -> {
                    sb.append(if (r.item.checked) "✓ " else "- ").append(r.item.name)
                    val q = r.item.quantityLabel()
                    if (q.isNotEmpty()) sb.append(" (").append(q).append(')')
                    if (r.item.note.isNotBlank()) sb.append(" - ").append(r.item.note)
                    sb.append('\n')
                }
                is Row.Cart -> if (includeChecked) sb.append("\nIn cart\n")
                else -> {}
            }
        }
        return sb.toString().trimEnd() + "\n"
    }

    fun remainingTotal(items: List<Item>): Double? {
        val priced = items.filter { !it.checked && it.price != null }
        if (priced.isEmpty()) return null
        return priced.sumOf { it.lineTotal() ?: 0.0 }
    }
}
