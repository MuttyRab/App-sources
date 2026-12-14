package com.mutty.shoppinglist

data class ShopList(
    val id: Long,
    val name: String,
    val position: Int,
    val total: Int = 0,
    val remaining: Int = 0,
)

data class Item(
    val id: Long,
    val listId: Long,
    val name: String,
    val quantity: Double = 1.0,
    val unit: String = "",
    val note: String = "",
    val category: String = "",
    val price: Double? = null,
    val checked: Boolean = false,
    val position: Int = 0,
    val checkedAt: Long = 0,
) {
    /** "2", "1.5 kg", "" when quantity is a plain 1 with no unit. */
    fun quantityLabel(): String {
        val q = formatQty(quantity)
        return when {
            unit.isNotBlank() -> "$q $unit"
            quantity != 1.0 -> "×$q"
            else -> ""
        }
    }

    fun lineTotal(): Double? = price?.let { it * (if (quantity > 0) quantity else 1.0) }
}

data class Suggestion(val name: String, val category: String, val unit: String)

fun formatQty(q: Double): String =
    if (q == Math.floor(q) && !q.isInfinite() && q < 1e9) q.toLong().toString()
    else String.format(java.util.Locale.US, "%.2f", q).trimEnd('0').trimEnd('.')
