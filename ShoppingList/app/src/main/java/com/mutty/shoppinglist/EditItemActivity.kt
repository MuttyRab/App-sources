package com.mutty.shoppinglist

import android.os.Bundle
import android.view.View
import android.widget.EditText
import android.widget.TextView
import androidx.activity.OnBackPressedCallback

/** Edits one item. Leaving the screen (Back) saves, like a notes app. */
class EditItemActivity : BaseActivity() {
    private lateinit var item: Item
    private lateinit var name: EditText
    private lateinit var qty: EditText
    private lateinit var unit: EditText
    private lateinit var price: EditText
    private lateinit var note: EditText
    private lateinit var categoryButton: TextView
    private var category = ""
    private var deleted = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val loaded = db.item(intent.getLongExtra("id", -1))
        if (loaded == null) { finish(); return }
        item = loaded
        setContentView(R.layout.activity_edit)
        name = findViewById(R.id.name)
        qty = findViewById(R.id.qty)
        unit = findViewById(R.id.unit)
        price = findViewById(R.id.price)
        note = findViewById(R.id.note)
        categoryButton = findViewById(R.id.category)

        if (savedInstanceState == null) {
            name.setText(item.name)
            qty.setText(formatQty(item.quantity))
            unit.setText(item.unit)
            price.setText(item.price?.let { formatQty(it) } ?: "")
            note.setText(item.note)
            category = item.category
        } else {
            category = savedInstanceState.getString("category", item.category)
        }
        showCategory()

        findViewById<View>(R.id.backButton).setOnClickListener { saveAndClose() }
        findViewById<View>(R.id.save).setOnClickListener { saveAndClose() }
        findViewById<View>(R.id.minus).setOnClickListener { bump(-1.0) }
        findViewById<View>(R.id.plus).setOnClickListener { bump(+1.0) }
        categoryButton.setOnClickListener { pickCategory() }
        findViewById<View>(R.id.delete).setOnClickListener {
            deleted = true
            db.deleteItems(listOf(item.id))
            UndoStore.put("Deleted ${item.name}", listOf(item))
            finish()
        }
        val move = findViewById<View>(R.id.moveList)
        val others = db.lists().filter { it.id != item.listId }
        move.visibility = if (others.isEmpty()) View.GONE else View.VISIBLE
        move.setOnClickListener {
            choose("Move to", others.map { it.name }) { which ->
                save()
                db.moveItemToList(item.id, others[which].id)
                finish()
            }
        }
        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() = saveAndClose()
        })
        if (savedInstanceState == null) {
            name.requestFocus()
            name.setSelection(name.text.length)
        }
    }

    /** OK on a text box moves to the next box; on the last one it saves. */
    override fun dispatchKeyEvent(event: android.view.KeyEvent): Boolean {
        val f = window.decorView.findFocus()
        if (event.keyCode == android.view.KeyEvent.KEYCODE_DPAD_CENTER && f is EditText) {
            if (event.action == android.view.KeyEvent.ACTION_UP) {
                if (f === note) saveAndClose() else f.focusSearch(View.FOCUS_DOWN)?.requestFocus()
            }
            return true
        }
        return super.dispatchKeyEvent(event)
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        outState.putString("category", category)
    }

    override fun onPause() {
        super.onPause()
        if (!deleted && !isFinishing) save()
    }

    private fun showCategory() {
        categoryButton.text = category.ifBlank { Categorizer.OTHER } + "  ▾"
        categoryButton.contentDescription = "Aisle: ${category.ifBlank { Categorizer.OTHER }}. Press to change"
    }

    private fun bump(d: Double) {
        val q = (qty.text.toString().replace(',', '.').toDoubleOrNull() ?: 1.0) + d
        qty.setText(formatQty(q.coerceAtLeast(1.0)))
    }

    private fun pickCategory() {
        val cats = db.categories()
        val opts = cats + "New aisle…"
        val cur = cats.indexOfFirst { it.equals(category.ifBlank { Categorizer.OTHER }, true) }
        choose("Aisle", opts, cur.coerceAtLeast(0)) { which ->
            if (which == cats.size) prompt("New aisle", "", "Add") { n ->
                if (n.isNotBlank()) { db.addCategory(n); category = n; showCategory() }
            } else { category = cats[which]; showCategory() }
        }
    }

    private fun save() {
        if (deleted) return
        val n = name.text.toString().trim()
        if (n.isEmpty()) return
        val q = qty.text.toString().replace(',', '.').toDoubleOrNull()?.takeIf { it > 0 } ?: 1.0
        val p = price.text.toString().replace(',', '.').trim().removePrefix("$").toDoubleOrNull()
        val updated = item.copy(name = n, quantity = q, unit = unit.text.toString().trim(),
            note = note.text.toString().trim(), category = category, price = p)
        if (updated != item) {
            db.updateItem(updated)
            if (updated.category != item.category || updated.name != item.name) db.learnCategory(updated.name, updated.category)
            item = updated
        }
    }

    private fun saveAndClose() {
        if (name.text.isBlank()) {
            name.error = "Give the item a name"
            name.requestFocus()
            return
        }
        save()
        finish()
    }
}
