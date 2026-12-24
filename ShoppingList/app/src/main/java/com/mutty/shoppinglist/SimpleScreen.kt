package com.mutty.shoppinglist

import android.annotation.SuppressLint
import android.os.Bundle
import android.view.KeyEvent
import android.view.LayoutInflater
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.ItemTouchHelper
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

data class SimpleRow(
    val key: String,
    val title: String,
    val detail: String = "",
    val icon: Int = 0,
    val draggable: Boolean = false,
    val header: Boolean = false,
)

class SimpleAdapter(
    private val onClick: (SimpleRow, Int) -> Unit,
    private val onLongClick: (SimpleRow, Int) -> Unit,
    private val onStartDrag: (RecyclerView.ViewHolder) -> Unit,
) : RecyclerView.Adapter<SimpleAdapter.VH>() {
    val rows = ArrayList<SimpleRow>()

    fun submit(newRows: List<SimpleRow>) {
        rows.clear(); rows.addAll(newRows)
        @Suppress("NotifyDataSetChanged") notifyDataSetChanged()
    }

    override fun getItemCount() = rows.size
    override fun getItemViewType(position: Int) = if (rows[position].header) 1 else 0

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val inf = LayoutInflater.from(parent.context)
        return VH(inf.inflate(if (viewType == 1) R.layout.row_header else R.layout.row_item, parent, false))
    }

    @SuppressLint("ClickableViewAccessibility")
    override fun onBindViewHolder(h: VH, position: Int) {
        val r = rows[position]
        if (r.header) {
            (h.itemView as TextView).text = r.title
            return
        }
        h.name!!.text = r.title
        h.detail!!.text = r.detail
        h.detail.visibility = if (r.detail.isEmpty()) View.GONE else View.VISIBLE
        if (r.icon != 0) {
            h.check!!.visibility = View.VISIBLE
            h.check.setImageResource(r.icon)
        } else h.check!!.visibility = View.GONE
        h.handle!!.visibility = if (r.draggable) View.VISIBLE else View.GONE
        h.handle.setOnTouchListener { _, ev ->
            if (ev.actionMasked == MotionEvent.ACTION_DOWN && r.draggable) onStartDrag(h)
            false
        }
        h.itemView.contentDescription = if (r.detail.isEmpty()) r.title else "${r.title}. ${r.detail}"
        h.itemView.setOnClickListener { val p = h.bindingAdapterPosition; if (p >= 0) onClick(rows[p], p) }
        h.itemView.setOnLongClickListener { val p = h.bindingAdapterPosition; if (p >= 0) onLongClick(rows[p], p); true }
    }

    class VH(v: View) : RecyclerView.ViewHolder(v) {
        val name: TextView? = v.findViewById(R.id.name)
        val detail: TextView? = v.findViewById(R.id.detail)
        val check: ImageView? = v.findViewById(R.id.check)
        val handle: ImageView? = v.findViewById(R.id.handle)
    }
}

/** A titled screen with an optional main button and a list of rows, with keypad reordering built in. */
abstract class SimpleScreen : BaseActivity() {
    protected lateinit var recycler: RecyclerView
    protected lateinit var adapter: SimpleAdapter
    protected lateinit var primary: TextView
    protected lateinit var footer: TextView
    private lateinit var lm: LinearLayoutManager
    private lateinit var touch: ItemTouchHelper
    private var movingKey: String? = null
    private var dragged = false

    abstract val screenTitle: String
    open val primaryLabel: String? = null
    open fun onPrimary() {}
    abstract fun buildRows(): List<SimpleRow>
    abstract fun onRowClick(row: SimpleRow)
    open fun onRowLongClick(row: SimpleRow) = onRowClick(row)
    /** Called after the person reorders rows, with the keys in their new order. */
    open fun onReordered(keys: List<String>) {}

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_simple)
        findViewById<TextView>(R.id.title).text = screenTitle
        findViewById<View>(R.id.backButton).setOnClickListener { finish() }
        primary = findViewById(R.id.primaryButton)
        footer = findViewById(R.id.footer)
        primaryLabel?.let { primary.text = it; primary.visibility = View.VISIBLE; primary.setOnClickListener { onPrimary() } }
        recycler = findViewById(R.id.recycler)
        lm = LinearLayoutManager(this)
        recycler.layoutManager = lm
        adapter = SimpleAdapter(
            { r, _ -> if (movingKey != null) endMove() else onRowClick(r) },
            { r, _ -> if (movingKey != null) endMove() else onRowLongClick(r) },
        ) { vh -> touch.startDrag(vh) }
        recycler.adapter = adapter
        touch = ItemTouchHelper(object : ItemTouchHelper.SimpleCallback(ItemTouchHelper.UP or ItemTouchHelper.DOWN, 0) {
            override fun isLongPressDragEnabled() = false
            override fun getMovementFlags(rv: RecyclerView, vh: RecyclerView.ViewHolder): Int {
                val r = adapter.rows.getOrNull(vh.bindingAdapterPosition)
                return if (r?.draggable == true) makeMovementFlags(ItemTouchHelper.UP or ItemTouchHelper.DOWN, 0) else 0
            }
            override fun onMove(rv: RecyclerView, vh: RecyclerView.ViewHolder, t: RecyclerView.ViewHolder): Boolean {
                val from = vh.bindingAdapterPosition; val to = t.bindingAdapterPosition
                if (adapter.rows.getOrNull(to)?.draggable != true) return false
                adapter.rows.add(to, adapter.rows.removeAt(from)); adapter.notifyItemMoved(from, to)
                dragged = true
                return true
            }
            override fun onSwiped(vh: RecyclerView.ViewHolder, direction: Int) {}
            override fun clearView(rv: RecyclerView, vh: RecyclerView.ViewHolder) {
                super.clearView(rv, vh)
                vh.itemView.isSelected = false
                if (dragged) { dragged = false; onReordered(adapter.rows.filter { it.draggable }.map { it.key }) }
            }
            override fun onSelectedChanged(vh: RecyclerView.ViewHolder?, actionState: Int) {
                super.onSelectedChanged(vh, actionState)
                if (actionState == ItemTouchHelper.ACTION_STATE_DRAG) vh?.itemView?.isSelected = true
            }
        })
        touch.attachToRecyclerView(recycler)
    }

    override fun onResume() {
        super.onResume()
        refresh()
        if (recycler.findFocus() == null) adapter.rows.firstOrNull { !it.header }?.let { focusKey(it.key) }
    }

    fun refresh(focusKey: String? = null) {
        adapter.submit(buildRows())
        if (focusKey != null) focusKey(focusKey)
    }

    fun focusKey(key: String) {
        val p = adapter.rows.indexOfFirst { it.key == key }
        if (p < 0) return
        // Near the top, keep the first rows in view instead of pushing them off screen.
        recycler.scrollToPosition(if (p <= 2) 0 else p)
        recycler.post {
            recycler.findViewHolderForAdapterPosition(p)?.itemView?.requestFocus() ?: recycler.post {
                recycler.findViewHolderForAdapterPosition(p)?.itemView?.requestFocus()
            }
        }
    }

    // Keypad move mode, shared by lists and aisles.
    fun startMove(key: String) {
        movingKey = key
        markMoving()
        footer.text = "Moving. Use ▲ ▼, then OK"
        footer.visibility = View.VISIBLE
        focusKey(key)
    }

    private fun markMoving() {
        val p = adapter.rows.indexOfFirst { it.key == movingKey }
        for (i in 0 until recycler.childCount) recycler.getChildAt(i).isActivated = false
        recycler.findViewHolderForAdapterPosition(p)?.itemView?.isActivated = true
    }

    private fun endMove() {
        val k = movingKey ?: return
        movingKey = null
        footer.visibility = View.GONE
        for (i in 0 until recycler.childCount) recycler.getChildAt(i).isActivated = false
        onReordered(adapter.rows.filter { it.draggable }.map { it.key })
        refresh(k)
    }

    private fun stepMove(delta: Int) {
        val from = adapter.rows.indexOfFirst { it.key == movingKey }
        val to = from + delta
        if (from < 0 || adapter.rows.getOrNull(to)?.draggable != true) return
        adapter.rows.add(to, adapter.rows.removeAt(from))
        adapter.notifyItemMoved(from, to)
        recycler.scrollToPosition(to)
        recycler.post {
            recycler.findViewHolderForAdapterPosition(to)?.itemView?.requestFocus()
            markMoving()
        }
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (movingKey != null) {
            val down = event.action == KeyEvent.ACTION_DOWN
            when (event.keyCode) {
                KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_2 -> { if (down) stepMove(-1); return true }
                KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_8 -> { if (down) stepMove(1); return true }
                KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_BACK, KeyEvent.KEYCODE_5 -> {
                    if (down) endMove(); return true
                }
                KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT -> return true
            }
        }
        if (event.action == KeyEvent.ACTION_DOWN && event.keyCode == KeyEvent.KEYCODE_POUND) {
            val v = recycler.focusedChild
            val p = if (v != null) recycler.getChildAdapterPosition(v) else -1
            adapter.rows.getOrNull(p)?.let { onRowLongClick(it); return true }
        }
        return super.dispatchKeyEvent(event)
    }
}
