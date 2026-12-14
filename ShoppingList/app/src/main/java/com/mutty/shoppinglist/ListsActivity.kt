package com.mutty.shoppinglist

import android.content.Intent

class ListsActivity : SimpleScreen() {
    override val screenTitle = "Your lists"
    override val primaryLabel = "+ New list"

    override fun buildRows(): List<SimpleRow> {
        val current = prefs.lastListId
        return db.lists().map { l ->
            val detail = buildString {
                append(
                    when {
                        l.total == 0 -> "Empty"
                        l.remaining == 0 -> "All ${l.total} done"
                        else -> "${l.remaining} left of ${l.total}"
                    }
                )
                if (l.id == current) append(". Open now")
            }
            SimpleRow("${l.id}", l.name, detail,
                icon = if (l.id == current) R.drawable.ic_check_on else R.drawable.ic_check_off, draggable = true)
        }
    }

    override fun onResume() {
        super.onResume()
        focusKey("${prefs.lastListId}")
    }

    override fun onPrimary() {
        prompt("New list", "", "Create") { name ->
            if (name.isBlank()) return@prompt
            val id = db.createList(name)
            prefs.lastListId = id
            finish()
        }
    }

    override fun onRowClick(row: SimpleRow) {
        prefs.lastListId = row.key.toLong()
        finish()
    }

    override fun onRowLongClick(row: SimpleRow) {
        val id = row.key.toLong()
        val list = db.list(id) ?: return
        val opts = ArrayList<Pair<String, () -> Unit>>()
        opts += "Open" to { onRowClick(row) }
        opts += "Rename" to {
            prompt("Rename list", list.name, "Save") { n -> if (n.isNotBlank()) { db.renameList(id, n); refresh("$id") } }
        }
        opts += "Copy as new list" to {
            prompt("Name for the copy", "${list.name} copy", "Copy") { n ->
                if (n.isNotBlank()) { val nid = db.duplicateList(id, n); refresh("$nid") }
            }
        }
        opts += "Share" to {
            val text = ListLogic.shareText(list.name, db.items(id), db.categories(), prefs.groupByCategory, includeChecked = false)
            startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain")
                .putExtra(Intent.EXTRA_SUBJECT, list.name).putExtra(Intent.EXTRA_TEXT, text), "Share ${list.name}"))
        }
        opts += "Move up or down" to { startMove(row.key) }
        opts += "Delete" to {
            val n = list.total
            confirm("Delete ${list.name}?", if (n > 0) "It has $n items. This can't be undone." else null, "Delete") {
                db.deleteList(id)
                if (db.lists().isEmpty()) db.createList("Groceries")
                if (prefs.lastListId == id) prefs.lastListId = db.lists().first().id
                refresh("${prefs.lastListId}")
            }
        }
        choose(list.name, opts.map { it.first }) { opts[it].second() }
    }

    override fun onReordered(keys: List<String>) {
        db.reorderLists(keys.map { it.toLong() })
    }
}
