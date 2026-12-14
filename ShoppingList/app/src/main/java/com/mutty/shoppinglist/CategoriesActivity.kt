package com.mutty.shoppinglist

class CategoriesActivity : SimpleScreen() {
    override val screenTitle = "Aisles"
    override val primaryLabel = "+ New aisle"

    override fun buildRows(): List<SimpleRow> =
        listOf(SimpleRow("tip", "In the order you walk the store", header = true)) +
            db.categories().map { SimpleRow(it, it, draggable = true) }

    override fun onPrimary() {
        prompt("New aisle", "", "Add") { n -> if (n.isNotBlank()) { db.addCategory(n); refresh(n) } }
    }

    override fun onRowClick(row: SimpleRow) = onRowLongClick(row)

    override fun onRowLongClick(row: SimpleRow) {
        val name = row.key
        val opts = listOf("Rename", "Move up or down", "Delete")
        choose(name, opts) { which ->
            when (which) {
                0 -> prompt("Rename aisle", name, "Save") { n -> if (n.isNotBlank()) { db.renameCategory(name, n); refresh(n) } }
                1 -> startMove(name)
                2 -> confirm("Delete $name?", "Items in this aisle move to Other.", "Delete") { db.deleteCategory(name); refresh() }
            }
        }
    }

    override fun onReordered(keys: List<String>) = db.reorderCategories(keys)
}
