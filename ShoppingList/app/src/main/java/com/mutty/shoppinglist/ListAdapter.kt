package com.mutty.shoppinglist

import android.annotation.SuppressLint
import android.graphics.Paint
import android.graphics.Typeface
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.StyleSpan
import android.view.LayoutInflater
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.DiffUtil
import androidx.recyclerview.widget.RecyclerView
import java.text.NumberFormat

sealed class Row {
    abstract val key: String

    data class Header(val category: String, val count: Int) : Row() {
        override val key get() = "h:$category"
    }

    data class ItemRow(val item: Item, val moving: Boolean = false) : Row() {
        override val key get() = "i:${item.id}"
    }

    data class Cart(val count: Int, val collapsed: Boolean, val total: Int = count) : Row() {
        override val key get() = "cart"
    }

    /** "Add item" entry at the top of the list. */
    object AddPrompt : Row() {
        override val key get() = "add"
    }

    data class Total(val text: String) : Row() {
        override val key get() = "total"
    }

    /** Plain guidance text, such as the empty-list hint. */
    data class Note(val text: String) : Row() {
        override val key get() = "note"
    }

    /** Rows shown while typing in the add box. */
    data class Suggest(val kind: Kind, val title: String, val detail: String, val item: Item? = null, val suggestion: Suggestion? = null) : Row() {
        enum class Kind { ADD, ON_LIST, IN_CART, HISTORY }
        override val key get() = "s:$kind:$title"
    }
}

class ListAdapter(
    private val onClick: (Row, Int) -> Unit,
    private val onLongClick: (Row, Int) -> Unit,
    private val onStartDrag: (RecyclerView.ViewHolder) -> Unit,
) : RecyclerView.Adapter<ListAdapter.VH>() {

    val rows = ArrayList<Row>()
    /** Row that gets focus when the person first presses a key after touching the screen. */
    var defaultFocusKey: String? = null
    var showPrices = true
    var strikeChecked = true
    private val money: NumberFormat = NumberFormat.getCurrencyInstance()

    init { setHasStableIds(true) }

    fun submit(newRows: List<Row>) {
        val old = ArrayList(rows)
        val diff = DiffUtil.calculateDiff(object : DiffUtil.Callback() {
            override fun getOldListSize() = old.size
            override fun getNewListSize() = newRows.size
            override fun areItemsTheSame(o: Int, n: Int) = old[o].key == newRows[n].key
            override fun areContentsTheSame(o: Int, n: Int) = old[o] == newRows[n]
        })
        rows.clear()
        rows.addAll(newRows)
        diff.dispatchUpdatesTo(this)
    }

    private val stableIds = HashMap<String, Long>()
    override fun getItemId(position: Int): Long = stableIds.getOrPut(rows[position].key) { stableIds.size + 1L }

    override fun getItemCount() = rows.size

    override fun getItemViewType(position: Int) = when (rows[position]) {
        is Row.Header -> 0
        is Row.ItemRow -> 1
        is Row.Cart -> 2
        is Row.Suggest -> 3
        is Row.AddPrompt -> 4
        is Row.Total -> 5
        is Row.Note -> 6
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val inf = LayoutInflater.from(parent.context)
        val layout = when (viewType) {
            0, 5 -> R.layout.row_header
            6 -> R.layout.row_note
            2 -> R.layout.row_cart
            else -> R.layout.row_item
        }
        return VH(inf.inflate(layout, parent, false))
    }

    @SuppressLint("ClickableViewAccessibility")
    override fun onBindViewHolder(h: VH, position: Int) {
        val row = rows[position]
        val v = h.itemView
        v.isFocusedByDefault = row.key == defaultFocusKey
        when (row) {
            is Row.Header -> {
                (v as TextView).text = if (row.count > 1) "${row.category}  (${row.count})" else row.category
                v.isFocusable = false
                return
            }
            is Row.Cart -> {
                h.cartLabel!!.text = "In cart: ${row.count} of ${row.total}"
                h.chevron!!.setImageResource(if (row.collapsed) R.drawable.ic_chevron_right else R.drawable.ic_chevron_down)
                v.contentDescription = h.cartLabel.text.toString() + if (row.collapsed) ", hidden. Press to show" else ", shown. Press to hide"
            }
            is Row.Total -> {
                (v as TextView).text = row.text
                v.isFocusable = false
                return
            }
            is Row.Note -> {
                (v as TextView).text = row.text
                return
            }
            is Row.ItemRow -> bindItem(h, row)
            is Row.Suggest -> bindSuggest(h, row)
            is Row.AddPrompt -> bindAddPrompt(h)
        }
        v.setOnClickListener { val p = h.bindingAdapterPosition; if (p != RecyclerView.NO_POSITION) onClick(rows[p], p) }
        v.setOnLongClickListener { val p = h.bindingAdapterPosition; if (p != RecyclerView.NO_POSITION) onLongClick(rows[p], p); true }
    }

    @SuppressLint("ClickableViewAccessibility")
    private fun bindItem(h: VH, row: Row.ItemRow) {
        val it = row.item
        val q = it.quantityLabel()
        h.name!!.text = if (q.isEmpty()) it.name else SpannableStringBuilder().apply {
            append(q.removePrefix("×"), StyleSpan(Typeface.BOLD), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
            append("\u00A0")
            append(it.name)
        }
        val checkedLook = it.checked && strikeChecked
        h.name.paintFlags = if (checkedLook) h.name.paintFlags or Paint.STRIKE_THRU_TEXT_FLAG
        else h.name.paintFlags and Paint.STRIKE_THRU_TEXT_FLAG.inv()
        h.name.alpha = if (it.checked) 0.7f else 1f
        h.check!!.setImageResource(if (it.checked) R.drawable.ic_check_on else R.drawable.ic_check_off)
        h.check.alpha = if (it.checked) 0.7f else 1f
        val parts = ArrayList<String>()
        if (showPrices) it.lineTotal()?.let { t -> parts += money.format(t) }
        if (it.note.isNotBlank()) parts += it.note
        h.detail!!.text = parts.joinToString(", ")
        h.detail.visibility = if (parts.isEmpty()) View.GONE else View.VISIBLE
        h.detail.alpha = if (it.checked) 0.7f else 1f
        h.itemView.isActivated = row.moving
        h.handle!!.visibility = if (it.checked) View.GONE else View.VISIBLE
        h.handle.setImageResource(R.drawable.ic_drag)
        h.handle.setOnTouchListener { _, ev ->
            if (ev.actionMasked == MotionEvent.ACTION_DOWN) onStartDrag(h)
            false
        }
        val state = if (it.checked) "in cart" else "to get"
        h.itemView.contentDescription = buildString {
            append(it.name)
            if (q.isNotEmpty()) append(", ").append(q)
            if (it.note.isNotBlank()) append(", ").append(it.note)
            append(", ").append(state)
            if (row.moving) append(". Moving: use up and down, then OK")
        }
    }

    private fun bindAddPrompt(h: VH) {
        h.name!!.text = "Add item"
        h.name.paintFlags = h.name.paintFlags and Paint.STRIKE_THRU_TEXT_FLAG.inv()
        h.name.alpha = 0.85f
        h.detail!!.visibility = View.GONE
        h.check!!.alpha = 1f
        h.check.setImageResource(R.drawable.ic_add)
        h.itemView.isActivated = false
        h.handle!!.visibility = View.GONE
        h.handle.setOnTouchListener(null)
        h.itemView.contentDescription = "Add item"
    }

    private fun bindSuggest(h: VH, row: Row.Suggest) {
        h.name!!.text = row.title
        h.name.paintFlags = h.name.paintFlags and Paint.STRIKE_THRU_TEXT_FLAG.inv()
        h.name.alpha = 1f
        h.detail!!.text = row.detail
        h.detail.alpha = 1f
        h.detail.visibility = if (row.detail.isEmpty()) View.GONE else View.VISIBLE
        h.check!!.alpha = 1f
        h.check.setImageResource(
            when (row.kind) {
                Row.Suggest.Kind.IN_CART -> R.drawable.ic_check_on
                Row.Suggest.Kind.ON_LIST -> R.drawable.ic_check_off
                else -> R.drawable.ic_add
            }
        )
        h.itemView.isActivated = false
        h.handle!!.visibility = View.GONE
        h.handle.setOnTouchListener(null)
        h.itemView.contentDescription = row.title + ". " + row.detail
    }

    class VH(v: View) : RecyclerView.ViewHolder(v) {
        val name: TextView? = v.findViewById(R.id.name)
        val detail: TextView? = v.findViewById(R.id.detail)
        val check: ImageView? = v.findViewById(R.id.check)
        val handle: ImageView? = v.findViewById(R.id.handle)
        val cartLabel: TextView? = v.findViewById(R.id.cartLabel)
        val chevron: ImageView? = v.findViewById(R.id.chevron)
    }
}
