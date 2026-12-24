package com.mutty.shoppinglist

import android.content.ClipboardManager
import android.content.Intent
import android.graphics.Canvas
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.speech.RecognizerIntent
import android.text.Editable
import android.text.TextWatcher
import android.view.HapticFeedbackConstants
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.EditorInfo
import android.widget.EditText
import android.widget.ImageView
import android.widget.TextView
import androidx.activity.result.contract.ActivityResultContracts
import androidx.recyclerview.widget.ItemTouchHelper
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import java.text.NumberFormat

class MainActivity : BaseActivity() {

    private lateinit var recycler: RecyclerView
    private lateinit var addField: EditText
    private lateinit var listName: TextView
    private lateinit var emptyView: TextView
    private lateinit var bottomBar: View
    private lateinit var bottomText: TextView
    private lateinit var bottomAction: TextView
    private lateinit var micButton: ImageView
    private lateinit var topBar: View
    private lateinit var addBar: View
    private lateinit var adapter: ListAdapter
    private lateinit var layoutManager: LinearLayoutManager
    private lateinit var touchHelper: ItemTouchHelper

    private var listId: Long = -1
    private var items: List<Item> = emptyList()
    private var categories: List<String> = emptyList()
    private var movingId: Long = -1
    private var moveDirty = false
    private var dragging = false
    private var pendingFocusItemId: Long = -1
    private var restoreScroll = true

    private val handler = Handler(Looper.getMainLooper())
    private val hideBottom = Runnable { bottomBar.visibility = View.GONE; undoAction = null }
    private var undoAction: (() -> Unit)? = null

    private val voice = registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { res ->
        val text = res.data?.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)?.firstOrNull()
        if (!text.isNullOrBlank()) addText(text.replace(" and ", ", "))
        if (adding) addField.requestFocus()
    }

    override fun keepsScreenOn() = true

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        recycler = findViewById(R.id.recycler)
        addField = findViewById(R.id.addField)
        listName = findViewById(R.id.listName)
        emptyView = findViewById(R.id.emptyView)
        bottomBar = findViewById(R.id.bottomBar)
        bottomText = findViewById(R.id.bottomText)
        bottomAction = findViewById(R.id.bottomAction)
        micButton = findViewById(R.id.micButton)
        topBar = findViewById(R.id.topBar)
        addBar = findViewById(R.id.addBar)

        adapter = ListAdapter(::onRowClick, ::onRowLongClick) { vh -> if (!isTyping()) touchHelper.startDrag(vh) }
        layoutManager = LinearLayoutManager(this)
        recycler.layoutManager = layoutManager
        recycler.adapter = adapter
        recycler.itemAnimator?.changeDuration = 120
        recycler.itemAnimator?.moveDuration = 160
        touchHelper = ItemTouchHelper(TouchCallback())
        touchHelper.attachToRecyclerView(recycler)

        findViewById<View>(R.id.listButton).setOnClickListener { openLists() }
        findViewById<View>(R.id.menuButton).setOnClickListener { showMenu() }
        bottomAction.setOnClickListener { runUndo() }

        addField.addTextChangedListener(object : TextWatcher {
            override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun afterTextChanged(s: Editable?) { render() }
        })
        addField.setOnEditorActionListener { _, actionId, ev ->
            val isEnter = ev != null && (ev.keyCode == KeyEvent.KEYCODE_ENTER || ev.keyCode == KeyEvent.KEYCODE_NUMPAD_ENTER)
            when {
                // A hardware Enter also sends its key-up here; swallow it so it can't close the box we just used.
                isEnter && ev!!.action != KeyEvent.ACTION_DOWN -> true
                actionId == EditorInfo.IME_ACTION_DONE || actionId == EditorInfo.IME_ACTION_GO || isEnter -> {
                    addFromField(); true
                }
                else -> false
            }
        }

        val canVoice = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).resolveActivity(packageManager) != null
        micButton.visibility = if (canVoice) View.VISIBLE else View.GONE
        micButton.setOnClickListener { startVoice() }

        findViewById<KeyRootLayout>(R.id.root).beforeKeyboard = ::openAddBeforeKeyboard

        handleIncomingShare(intent)
    }

    /** Key-down of the T9 key that opened the add box, so its literal digit can be dropped if the keyboard app passes on it. */
    private var openingDigit: Int = -1

    /**
     * A T9 number key pressed on the list: open the add box before the keyboard app sees the key,
     * so the keyboard app (not this app) turns it into a letter, with T9 or multi-tap as the person set it.
     */
    private fun openAddBeforeKeyboard(event: KeyEvent) {
        val kc = event.keyCode
        if (event.action != KeyEvent.ACTION_DOWN || event.repeatCount != 0) return
        if (kc !in KeyEvent.KEYCODE_0..KeyEvent.KEYCODE_9 || movingId >= 0) return
        if (event.unicodeChar.let { it != 0 && Character.isLetter(it) }) return
        if (window.decorView.findFocus() is EditText) return
        if (event.isCtrlPressed || event.isAltPressed) return
        openingDigit = kc
        enterAddMode(null)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleIncomingShare(intent)
    }

    override fun onResume() {
        super.onResume()
        if (isFinishing) return
        load()
        UndoStore.take()?.let { (msg, items) -> offerUndo(msg) { db.restoreItems(items); load() } }
        // The list itself is always the first thing on screen. Help stays one press away in the menu.
        prefs.seenHelp = true
    }

    override fun onPause() {
        super.onPause()
        ListWidget.refresh(this)
        if (movingId >= 0) finishMove()
        if (listId >= 0 && !adding) saveScroll()
    }

    // ---------- Data ----------

    private fun load() {
        val lists = db.lists()
        var current = lists.firstOrNull { it.id == prefs.lastListId }
        if (current == null) {
            current = lists.firstOrNull() ?: db.createList("Groceries").let { db.list(it)!! }
            prefs.lastListId = current.id
        }
        if (current.id != listId) restoreScroll = true
        listId = current.id
        listName.text = current.name
        categories = db.categories()
        items = db.items(listId)
        render()
    }

    private fun reloadItems() {
        items = db.items(listId)
        render()
    }

    private fun isTyping() = addField.text.isNotBlank()

    /** Items bought before that are not on the list now, for the "Suggestions" section. */
    private fun suggestedItems(): List<Suggestion> {
        val onList = items.map { it.name.lowercase() }.toSet()
        return db.frequent(16).filter { it.name.lowercase() !in onList }.take(6)
    }

    private fun render() {
        adapter.showPrices = prefs.showPrices
        adapter.strikeChecked = true
        val rows = ArrayList<Row>()
        if (isTyping()) rows += suggestionRows(addField.text.toString())
        else {
            // The list comes first. Adding, the cart, the total and suggestions all sit below it.
            val listRows = ListLogic.buildRows(
                items, categories, prefs.groupByCategory,
                moveCheckedToCart = prefs.checkedMode == Prefs.CheckedMode.MOVE_TO_CART,
                cartCollapsed = prefs.cartCollapsed, movingId = movingId,
            )
            val cartAt = listRows.indexOfFirst { it is Row.Cart }.let { if (it < 0) listRows.size else it }
            rows += listRows.subList(0, cartAt)
            if (items.isEmpty()) rows += Row.Note(
                if (adding) "Type an item, then OK. Add several at once: milk, 2 eggs, bread"
                else "This list is empty. Just start typing, or press OK on Add item"
            )
            if (!adding) rows += Row.AddPrompt
            rows += listRows.subList(cartAt, listRows.size)
            if (prefs.showPrices) ListLogic.remainingTotal(items)?.let {
                rows += Row.Total("Still to buy: " + NumberFormat.getCurrencyInstance().format(it))
            }
            val often = suggestedItems()
            if (often.isNotEmpty()) {
                val open = prefs.suggestionsOpen
                rows += Row.SuggestToggle(often.size, open)
                if (open) often.forEach {
                    rows += Row.Suggest(Row.Suggest.Kind.HISTORY, it.name, it.category, suggestion = it)
                }
            }
        }
        adapter.submit(rows)
        updateSummary()
        emptyView.visibility = View.GONE
        if (restoreScroll && !isTyping() && rows.isNotEmpty()) {
            restoreScroll = false
            val (pos, offset) = savedScroll(rows)
            layoutManager.scrollToPositionWithOffset(pos, offset)
            if (!adding) focusRowNear(pos, preferAfter = true)
        }
        if (pendingFocusItemId >= 0) {
            val id = pendingFocusItemId
            pendingFocusItemId = -1
            focusItem(id)
        }
    }

    private fun saveScroll() {
        val first = layoutManager.findFirstVisibleItemPosition()
        val row = adapter.rows.getOrNull(first)
        val top = layoutManager.findViewByPosition(first)?.top ?: 0
        prefs.setScrollKeyFor(listId, row?.key, top)
        prefs.setScrollFor(listId, first.coerceAtLeast(0))
    }

    /** Where to put the list on opening: the row that was at the top last time, or the top of the list. */
    private fun savedScroll(rows: List<Row>): Pair<Int, Int> {
        val key = prefs.scrollKeyFor(listId)
        if (key != null) {
            val p = rows.indexOfFirst { it.key == key }
            if (p >= 0) return p to prefs.scrollOffsetFor(listId).coerceAtMost(0)
        }
        // Saved by 1.0.0, which had an "Add item" row above the list: step back one row.
        val old = prefs.scrollFor(listId) - 1
        return (if (old <= 0) 0 else old.coerceIn(0, rows.size - 1)) to 0
    }

    private fun updateSummary() {
        val left = items.count { !it.checked }
        val total = items.size
        findViewById<View>(R.id.listButton).contentDescription =
            "${listName.text}, $left of $total left. Press to switch lists"
    }

    // ---------- Add mode: the add box replaces the top bar while typing ----------

    private var adding = false

    private fun enterAddMode(initial: String? = null) {
        if (movingId >= 0) finishMove()
        if (!adding) {
            adding = true
            topBar.visibility = View.GONE
            addBar.visibility = View.VISIBLE
        }
        addField.requestFocus()
        if (initial != null) {
            addField.append(initial)
            addField.setSelection(addField.text.length)
        }
        showKeyboard(addField)
        render()
    }

    private fun exitAddMode() {
        if (!adding) return
        adding = false
        addField.setText("")
        hideKeyboard(addField)
        addBar.visibility = View.GONE
        topBar.visibility = View.VISIBLE
        render()
        focusRowNear(0, preferAfter = true)
    }

    private fun suggestionRows(text: String): List<Row> {
        val rows = ArrayList<Row>()
        val parsed = QuickAdd.parseAll(text)
        if (parsed.isEmpty()) return rows
        val title = if (parsed.size == 1) "Add ${parsed[0].name}" else "Add ${parsed.size} items"
        val detail = if (parsed.size == 1) {
            val p = parsed[0]
            val q = Item(0, 0, p.name, p.quantity, p.unit).quantityLabel()
            listOfNotNull(q.ifEmpty { null }, guessCategory(p.name).ifEmpty { null }).joinToString(", ")
        } else parsed.joinToString(", ") { it.name }
        rows += Row.Suggest(Row.Suggest.Kind.ADD, title, detail)
        // Only match on the last entry the person is typing.
        val needle = parsed.last().name.lowercase()
        val onList = items.filter { it.name.lowercase().contains(needle) }.take(6)
        onList.forEach {
            rows += Row.Suggest(
                if (it.checked) Row.Suggest.Kind.IN_CART else Row.Suggest.Kind.ON_LIST, it.name,
                if (it.checked) "In cart, OK puts it back" else "On the list", item = it,
            )
        }
        val names = onList.map { it.name.lowercase() }.toSet() + items.map { it.name.lowercase() }
        db.suggestions(needle, 8).filter { it.name.lowercase() !in names && it.name.lowercase() != needle }.take(6).forEach {
            rows += Row.Suggest(Row.Suggest.Kind.HISTORY, it.name, it.category.ifBlank { "Bought before" }, suggestion = it)
        }
        return rows
    }

    private fun guessCategory(name: String): String =
        db.learned(name)?.category?.takeIf { it.isNotBlank() } ?: Categorizer.guess(name)

    // ---------- Adding ----------

    private var lastAddAt = 0L

    private fun addFromField() {
        val text = addField.text.toString()
        if (text.isBlank()) {
            // OK on an empty add box closes it, but not a second "done" that arrives right after an add.
            if (android.os.SystemClock.uptimeMillis() - lastAddAt > 600) exitAddMode()
            return
        }
        lastAddAt = android.os.SystemClock.uptimeMillis()
        addText(text)
        addField.setText("")
        // Reset any half-typed T9 word so the next item starts clean.
        (getSystemService(INPUT_METHOD_SERVICE) as android.view.inputmethod.InputMethodManager).restartInput(addField)
    }

    private fun addText(text: String) = addParsedList(QuickAdd.parseAll(text))

    private fun addParsedList(parsed: List<QuickAdd.Parsed>) {
        if (parsed.isEmpty()) return
        val addedIds = ArrayList<Long>()
        var lastMsg = ""
        db.transaction {
            for (p in parsed) {
                val r = addParsed(p.name, p.quantity, p.unit, p.explicitQty, note = p.note)
                if (r.first > 0) addedIds += r.first
                lastMsg = r.second
            }
        }
        reloadItems()
        val msg = if (parsed.size > 1) "Added ${addedIds.size} items" else lastMsg
        if (addedIds.isNotEmpty()) {
            offerUndo(msg) { db.deleteItems(addedIds); reloadItems() }
            scrollToItem(addedIds.last())
        } else showMessage(msg)
        buzz()
    }

    /** Returns (new item id or -1, message). */
    private fun addParsed(name: String, qty: Double, unit: String, explicitQty: Boolean, known: Suggestion? = null, note: String = ""): Pair<Long, String> {
        val existing = items.firstOrNull { it.name.equals(name, ignoreCase = true) }
        if (existing != null) {
            var updated = existing
            if (explicitQty) updated = updated.copy(quantity = qty, unit = unit.ifEmpty { updated.unit })
            if (existing.checked) {
                db.updateItem(updated.copy(checked = false, checkedAt = 0))
                items = db.items(listId)
                return -1L to "${existing.name} is back on the list"
            }
            if (updated != existing) {
                db.updateItem(updated)
                items = db.items(listId)
                return -1L to "${existing.name} changed to ${updated.quantityLabel().ifEmpty { "1" }}"
            }
            pendingFocusItemId = existing.id
            return -1L to "${existing.name} is already on the list"
        }
        val learned = known ?: db.learned(name)
        val finalName = learned?.name?.takeIf { it.equals(name, true) } ?: name
        val category = learned?.category?.takeIf { it.isNotBlank() } ?: Categorizer.guess(finalName)
        val finalUnit = unit.ifEmpty { if (!explicitQty) learned?.unit.orEmpty() else "" }
        if (category.isNotBlank()) db.ensureCategory(category)
        val id = db.insertItem(
            Item(0, listId, finalName, qty, finalUnit, note = note, category = category),
            atTop = prefs.newItemsOnTop,
        )
        db.remember(finalName, category, finalUnit)
        items = db.items(listId)
        return id to "Added $finalName"
    }

    private fun startVoice() {
        val i = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH)
            .putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
            .putExtra(RecognizerIntent.EXTRA_PROMPT, "Say items, like: milk and two eggs")
        runCatching { voice.launch(i) }.onFailure { showMessage("Voice input is not available on this phone") }
    }

    private fun handleIncomingShare(intent: Intent?) {
        if (intent?.action != Intent.ACTION_SEND) return
        val text = intent.getStringExtra(Intent.EXTRA_TEXT) ?: return
        intent.action = Intent.ACTION_MAIN
        val lines = QuickAdd.parseShared(text, db.categories())
        if (lines.isEmpty()) return
        handler.post {
            val lists = db.lists()
            val targetName = db.list(prefs.lastListId)?.name ?: lists.firstOrNull()?.name ?: "Groceries"
            confirm("Add ${lines.size} items?", lines.joinToString(", ") { it.name }.take(400), "Add to $targetName") {
                load(); addParsedList(lines)
            }
        }
    }

    // ---------- Rows ----------

    private fun onRowClick(row: Row, pos: Int) {
        when (row) {
            is Row.ItemRow -> if (movingId >= 0) finishMove() else toggle(row.item, pos)
            is Row.AddPrompt -> enterAddMode()
            is Row.Cart -> {
                prefs.cartCollapsed = !prefs.cartCollapsed
                render()
                focusRowNear(pos, preferAfter = true)
            }
            is Row.SuggestToggle -> {
                prefs.suggestionsOpen = !prefs.suggestionsOpen
                render()
                focusAdapterPos(adapter.rows.indexOfFirst { it is Row.SuggestToggle }.coerceAtLeast(0))
                if (prefs.suggestionsOpen) recycler.post { recycler.smoothScrollToPosition(adapter.rows.size - 1) }
            }
            is Row.Suggest -> when (row.kind) {
                Row.Suggest.Kind.ADD -> addFromField()
                Row.Suggest.Kind.ON_LIST -> {
                    addField.setText("")
                    focusItem(row.item!!.id)
                    showMessage("${row.item.name} is already on the list")
                }
                Row.Suggest.Kind.IN_CART -> {
                    db.setChecked(row.item!!.id, false)
                    addField.setText("")
                    reloadItems()
                    showMessage("${row.item.name} is back on the list")
                    addField.requestFocus()
                }
                Row.Suggest.Kind.HISTORY -> if (!isTyping()) addSuggested(row.suggestion!!, pos) else {
                    val s = row.suggestion!!
                    val p = QuickAdd.parseAll(addField.text.toString()).lastOrNull()
                    val (id, msg) = addParsed(s.name, p?.quantity ?: 1.0, p?.unit.orEmpty(), p?.explicitQty == true, s)
                    addField.setText("")
                    reloadItems()
                    if (id > 0) offerUndo(msg) { db.deleteItems(listOf(id)); reloadItems() } else showMessage(msg)
                    addField.requestFocus()
                    buzz()
                }
            }
            else -> {}
        }
    }

    /** Adds an item from the bottom "Suggestions" section and stays in that section. */
    private fun addSuggested(s: Suggestion, pos: Int) {
        val (id, msg) = addParsed(s.name, 1.0, "", false, s)
        reloadItems()
        if (id > 0) offerUndo(msg) { db.deleteItems(listOf(id)); reloadItems() } else showMessage(msg)
        buzz()
        if (adding) { addField.requestFocus(); return }
        // The new item joins the list above, so the next suggestion is now one row further down.
        val next = adapter.rows.withIndex().firstOrNull { it.index >= pos && it.value is Row.Suggest }?.index
        focusAdapterPos(next ?: adapter.rows.indexOfFirst { it is Row.SuggestToggle }.coerceAtLeast(0))
    }

    private fun onRowLongClick(row: Row, pos: Int) {
        if (movingId >= 0) { finishMove(); return }
        when (row) {
            is Row.ItemRow -> itemActions(row.item)
            is Row.Suggest -> row.item?.let { itemActions(it) }
            else -> {}
        }
    }

    private fun toggle(item: Item, pos: Int) {
        db.setChecked(item.id, !item.checked)
        buzz()
        items = db.items(listId)
        val wasFocused = recycler.findViewHolderForAdapterPosition(pos)?.itemView?.hasFocus() == true
        render()
        if (prefs.checkedMode == Prefs.CheckedMode.MOVE_TO_CART) {
            // Keep the place in the list so OK, OK, OK works down the aisle.
            if (wasFocused || !adding) focusRowNear(pos, preferAfter = true)
        }
        val left = items.count { !it.checked }
        if (!item.checked && left == 0 && items.isNotEmpty()) {
            offerAction("All done! Uncheck all to reuse this list?", "Uncheck all") {
                db.uncheckAll(listId); reloadItems()
            }
        }
    }

    private fun itemActions(item: Item) {
        val opts = ArrayList<Pair<String, () -> Unit>>()
        opts += "Edit" to { openEdit(item.id) }
        opts += (if (item.checked) "Uncheck" else "Check off") to {
            val p = adapter.rows.indexOfFirst { it is Row.ItemRow && it.item.id == item.id }
            toggle(item, p.coerceAtLeast(0))
        }
        opts += "One more" to { changeQty(item, +1.0) }
        if (item.quantity > 1) opts += "One less" to { changeQty(item, -1.0) }
        if (!item.checked || prefs.checkedMode == Prefs.CheckedMode.KEEP_IN_PLACE) opts += "Move" to { startMove(item.id) }
        opts += "Aisle" to { pickCategory(item) }
        if (db.lists().size > 1) opts += "Other list" to { moveToList(item) }
        opts += "Delete" to { deleteItems(listOf(item)) }
        choose(item.name, opts.map { it.first }) { opts[it].second() }
    }

    private fun changeQty(item: Item, delta: Double) {
        val q = (item.quantity + delta).coerceAtLeast(1.0)
        db.updateItem(item.copy(quantity = q))
        reloadItems()
        focusItem(item.id)
    }

    private fun pickCategory(item: Item) {
        val cats = categories
        val opts = cats + "New aisle…"
        val cur = cats.indexOfFirst { it.equals(ListLogic.categoryOf(item), true) }
        choose("Aisle for ${item.name}", opts, cur.coerceAtLeast(0)) { which ->
            if (which == cats.size) {
                prompt("New aisle", "", "Add") { name ->
                    if (name.isNotBlank()) { db.addCategory(name); setCategory(item, name) }
                }
            } else setCategory(item, cats[which])
        }
    }

    private fun setCategory(item: Item, cat: String) {
        db.updateItem(item.copy(category = cat))
        db.learnCategory(item.name, cat)
        categories = db.categories()
        reloadItems()
        focusItem(item.id)
    }

    private fun moveToList(item: Item) {
        val others = db.lists().filter { it.id != listId }
        choose("Move ${item.name} to", others.map { it.name }) { which ->
            val target = others[which]
            db.moveItemToList(item.id, target.id)
            reloadItems()
            offerUndo("Moved to ${target.name}") { db.moveItemToList(item.id, listId); reloadItems() }
        }
    }

    private fun deleteItems(toDelete: List<Item>) {
        if (toDelete.isEmpty()) return
        val pos = adapter.rows.indexOfFirst { it is Row.ItemRow && it.item.id == toDelete.first().id }
        db.deleteItems(toDelete.map { it.id })
        reloadItems()
        if (pos >= 0 && !adding) focusRowNear(pos, preferAfter = true)
        val msg = if (toDelete.size == 1) "Deleted ${toDelete[0].name}" else "Deleted ${toDelete.size} items"
        offerUndo(msg) { db.restoreItems(toDelete); reloadItems() }
    }

    // ---------- Keypad reordering ----------

    private fun startMove(id: Long) {
        if (adding) exitAddMode()
        movingId = id
        moveDirty = false
        render()
        focusItem(id)
        offerAction("Moving: ▲ ▼, then OK", "Done") { finishMove() }
    }

    private fun moveBy(delta: Int) {
        val rows = adapter.rows
        val from = rows.indexOfFirst { it is Row.ItemRow && it.item.id == movingId }
        if (from < 0) return
        var to = from + delta
        val group = prefs.groupByCategory
        // Step over a header so one press crosses into the next aisle.
        if (!ListLogic.canMoveTo(rows, from, to, group)) return
        ListLogic.move(rows, from, to)
        adapter.notifyItemMoved(from, to)
        moveDirty = true
        // Crossing a header: also note which aisle the item is now in, so the move persists correctly.
        recycler.scrollToPosition(to)
        focusAdapterPos(to)
        buzz()
    }

    private fun finishMove() {
        if (movingId < 0) return
        val id = movingId
        movingId = -1
        if (moveDirty) persistOrder() else render()
        hideBottomNow()
        focusItem(id)
    }

    private fun persistOrder() {
        val group = prefs.groupByCategory
        val ordered = ListLogic.orderFromRows(adapter.rows, group)
        val before = items.associateBy { it.id }
        db.saveOrder(ordered)
        ordered.forEach { n ->
            val o = before[n.id]
            if (o != null && !o.category.equals(n.category, true)) db.learnCategory(n.name, n.category)
        }
        items = db.items(listId)
        render()
    }

    // ---------- Focus helpers ----------

    private fun focusItem(id: Long) {
        val p = adapter.rows.indexOfFirst { (it is Row.ItemRow && it.item.id == id) }
        if (p >= 0) {
            recycler.scrollToPosition(p)
            focusAdapterPos(p)
        }
    }

    private fun scrollToItem(id: Long) {
        if (isTyping()) return
        val p = adapter.rows.indexOfFirst { it is Row.ItemRow && it.item.id == id }
        if (p >= 0) recycler.post { recycler.smoothScrollToPosition(p) }
    }

    private fun focusAdapterPos(p: Int) {
        val key = adapter.rows.getOrNull(p)?.key
        adapter.defaultFocusKey = key
        for (i in 0 until recycler.childCount) {
            val c = recycler.getChildAt(i)
            c.isFocusedByDefault = adapter.rows.getOrNull(recycler.getChildAdapterPosition(c))?.key == key
        }
        recycler.post {
            val vh = recycler.findViewHolderForAdapterPosition(p)
            if (vh != null) vh.itemView.requestFocus()
            else {
                layoutManager.scrollToPositionWithOffset(p, recycler.height / 3)
                recycler.post { recycler.findViewHolderForAdapterPosition(p)?.itemView?.requestFocus() }
            }
        }
    }

    /** Focuses the first focusable row at or after [pos] (or before it when there is none). */
    private fun focusRowNear(pos: Int, preferAfter: Boolean) {
        val rows = adapter.rows
        if (rows.isEmpty()) { if (adding) addField.requestFocus(); return }
        val focusable = { i: Int -> rows[i] !is Row.Header && rows[i] !is Row.Total && rows[i] !is Row.Note }
        var target = -1
        val start = pos.coerceIn(0, rows.size - 1)
        if (preferAfter) {
            for (i in start until rows.size) if (focusable(i)) { target = i; break }
            if (target < 0) for (i in start downTo 0) if (focusable(i)) { target = i; break }
        }
        if (target < 0) target = start
        // Never jump into the cart section if there are items still to get above it.
        if ((rows[target] is Row.Cart || rows[target] is Row.AddPrompt) && target > 0) {
            val prev = (target - 1 downTo 0).firstOrNull { rows[it] is Row.ItemRow }
            if (prev != null) target = prev
        }
        focusAdapterPos(target)
    }

    // ---------- Keys ----------

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (movingId >= 0 && event.action == KeyEvent.ACTION_DOWN) {
            when (event.keyCode) {
                KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_2 -> { moveBy(-1); return true }
                KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_8 -> { moveBy(+1); return true }
                KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_BACK,
                KeyEvent.KEYCODE_5, KeyEvent.KEYCODE_ESCAPE -> { finishMove(); return true }
                KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT -> return true
            }
        }
        if (movingId >= 0 && event.action == KeyEvent.ACTION_UP) {
            when (event.keyCode) {
                KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_DPAD_CENTER,
                KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_BACK, KeyEvent.KEYCODE_2, KeyEvent.KEYCODE_8,
                KeyEvent.KEYCODE_5, KeyEvent.KEYCODE_ESCAPE -> return true
            }
        }
        // The key that opened the add box reached here, so the keyboard app passed on it:
        // drop it rather than type a stray digit.
        if (openingDigit >= 0 && event.keyCode == openingDigit) {
            if (event.action == KeyEvent.ACTION_UP) openingDigit = -1
            return true
        }
        if (event.action == KeyEvent.ACTION_DOWN) openingDigit = -1
        // OK in the add box adds the item (a text box would otherwise just reopen the keyboard).
        if (event.keyCode == KeyEvent.KEYCODE_DPAD_CENTER && addField.isFocused) {
            if (event.action == KeyEvent.ACTION_UP) addFromField()
            return true
        }
        if (event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 0 && window.decorView.findFocus() !is EditText) {
            when (event.keyCode) {
                KeyEvent.KEYCODE_STAR -> { openLists(); return true }
                KeyEvent.KEYCODE_POUND -> { focusedItem()?.let { itemActions(it) } ?: showMenu(); return true }
                KeyEvent.KEYCODE_MENU -> { showMenu(); return true }
                KeyEvent.KEYCODE_DPAD_RIGHT -> focusedItem()?.let { itemActions(it); return true }
            }
            val kc = event.keyCode
            val isLetter = kc in KeyEvent.KEYCODE_A..KeyEvent.KEYCODE_Z
            val isDigit = kc in KeyEvent.KEYCODE_0..KeyEvent.KEYCODE_9
            if ((isLetter || isDigit) && !event.isCtrlPressed && !event.isAltPressed) {
                val ch = event.unicodeChar
                if (isLetter && ch != 0) {
                    // A real letter key (QWERTY keyboard): type it straight in.
                    enterAddMode(String(Character.toChars(ch)).uppercase())
                } else {
                    // A number key the keyboard app did not take (focus was elsewhere): open the add box.
                    enterAddMode(null)
                }
                return true
            }
        }
        if (event.action == KeyEvent.ACTION_DOWN && event.keyCode == KeyEvent.KEYCODE_BACK && event.repeatCount == 0) {
            if (addField.text.isNotEmpty()) { addField.setText(""); return true }
            if (adding) { exitAddMode(); return true }
        }
        return super.dispatchKeyEvent(event)
    }

    private fun focusedItem(): Item? {
        val v = recycler.focusedChild ?: return null
        val p = recycler.getChildAdapterPosition(v)
        return (adapter.rows.getOrNull(p) as? Row.ItemRow)?.item
    }

    // ---------- Menu ----------

    private fun showMenu() {
        val anyChecked = items.any { it.checked }
        val opts = ArrayList<Pair<String, () -> Unit>>()
        opts += "Add item" to { enterAddMode() }
        opts += "Lists" to { openLists() }
        opts += "Share" to { shareList() }
        if (anyChecked) opts += "Uncheck all" to {
            val snapshot = items
            db.uncheckAll(listId); reloadItems()
            offerUndo("Unchecked all") { db.restoreItems(snapshot); reloadItems() }
        }
        if (anyChecked) opts += "Clear cart" to { deleteItems(items.filter { it.checked }) }
        opts += (if (prefs.groupByCategory) "Ungroup aisles" else "Group by aisle") to {
            prefs.groupByCategory = !prefs.groupByCategory; render()
        }
        opts += "Sort A to Z" to { sortAZ() }
        opts += "Paste items" to { pasteItems() }
        opts += "Aisles" to { startActivity(Intent(this, CategoriesActivity::class.java)) }
        if (items.isNotEmpty()) opts += "Delete all" to {
            confirm("Delete all ${items.size} items?", "You can undo this right after.", "Delete all") { deleteItems(items) }
        }
        opts += "Settings" to { startActivity(Intent(this, SettingsActivity::class.java)) }
        opts += "Help" to { startActivity(Intent(this, HelpActivity::class.java)) }
        choose(null, opts.map { it.first }) { opts[it].second() }
    }

    private fun sortAZ() {
        val snapshot = items
        val sorted = items.filter { !it.checked }.sortedBy { it.name.lowercase() }
        db.saveOrder(sorted)
        reloadItems()
        offerUndo("Sorted A to Z") { db.restoreItems(snapshot); reloadItems() }
    }

    private fun pasteItems() {
        val cm = getSystemService(CLIPBOARD_SERVICE) as ClipboardManager
        val text = cm.primaryClip?.takeIf { it.itemCount > 0 }?.getItemAt(0)?.coerceToText(this)?.toString()
        if (text.isNullOrBlank()) { showMessage("Copy a list first, then paste it here"); return }
        val parsed = QuickAdd.parseShared(text, categories)
        if (parsed.isEmpty()) { showMessage("No items found in what you copied"); return }
        confirm("Add ${parsed.size} items?", parsed.joinToString(", ") { it.name }.take(400), "Add") { addParsedList(parsed) }
    }

    private fun shareList() {
        val name = listName.text.toString()
        val send = { all: Boolean ->
            val text = ListLogic.shareText(name, items, categories, prefs.groupByCategory, includeChecked = all)
            val i = Intent(Intent.ACTION_SEND).setType("text/plain")
                .putExtra(Intent.EXTRA_SUBJECT, name).putExtra(Intent.EXTRA_TEXT, text)
            startActivity(Intent.createChooser(i, "Share $name"))
        }
        if (items.none { it.checked }) send(true)
        else choose("Share", listOf("Items still to get", "Whole list")) { send(it == 1) }
    }

    private fun openLists() {
        startActivity(Intent(this, ListsActivity::class.java))
    }

    private fun openEdit(id: Long) {
        pendingFocusItemId = id
        startActivity(Intent(this, EditItemActivity::class.java).putExtra("id", id))
    }

    // ---------- Bottom bar (undo / messages) ----------

    private fun offerUndo(msg: String, undo: () -> Unit) = offerAction(msg, "Undo", undo)

    private fun offerAction(msg: String, label: String, action: () -> Unit) {
        handler.removeCallbacks(hideBottom)
        undoAction = action
        bottomText.text = msg
        bottomAction.text = label
        bottomAction.visibility = View.VISIBLE
        bottomBar.visibility = View.VISIBLE
        handler.postDelayed(hideBottom, if (label == "Done") 60_000 else 10_000)
    }

    private fun showMessage(msg: String) {
        handler.removeCallbacks(hideBottom)
        undoAction = null
        bottomText.text = msg
        bottomAction.visibility = View.GONE
        bottomBar.visibility = View.VISIBLE
        handler.postDelayed(hideBottom, 3_500)
    }

    private fun hideBottomNow() {
        handler.removeCallbacks(hideBottom)
        bottomBar.visibility = View.GONE
        undoAction = null
    }

    private fun runUndo() {
        val a = undoAction
        hideBottomNow()
        a?.invoke()
    }

    private fun buzz() {
        if (prefs.vibrate) recycler.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP)
    }

    // ---------- Touch: drag to reorder, swipe to check or delete ----------

    private inner class TouchCallback : ItemTouchHelper.Callback() {
        override fun isLongPressDragEnabled() = false
        override fun isItemViewSwipeEnabled() = movingId < 0 && !isTyping()

        override fun getMovementFlags(rv: RecyclerView, vh: RecyclerView.ViewHolder): Int {
            val row = adapter.rows.getOrNull(vh.bindingAdapterPosition) as? Row.ItemRow ?: return 0
            val inCartSection = row.item.checked && prefs.checkedMode == Prefs.CheckedMode.MOVE_TO_CART
            val drag = if (inCartSection || adding) 0 else ItemTouchHelper.UP or ItemTouchHelper.DOWN
            return makeMovementFlags(drag, ItemTouchHelper.START or ItemTouchHelper.END)
        }

        override fun onMove(rv: RecyclerView, vh: RecyclerView.ViewHolder, target: RecyclerView.ViewHolder): Boolean {
            val from = vh.bindingAdapterPosition
            val to = target.bindingAdapterPosition
            if (!ListLogic.canMoveTo(adapter.rows, from, to, prefs.groupByCategory)) return false
            ListLogic.move(adapter.rows, from, to)
            adapter.notifyItemMoved(from, to)
            dragging = true
            return true
        }

        override fun onSwiped(vh: RecyclerView.ViewHolder, direction: Int) {
            val p = vh.bindingAdapterPosition
            val row = adapter.rows.getOrNull(p) as? Row.ItemRow
            if (row == null) { render(); return }
            if (direction == ItemTouchHelper.START) deleteItems(listOf(row.item)) else toggle(row.item, p)
        }

        override fun clearView(rv: RecyclerView, vh: RecyclerView.ViewHolder) {
            super.clearView(rv, vh)
            vh.itemView.alpha = 1f
            vh.itemView.isSelected = false
            if (dragging) {
                dragging = false
                persistOrder()
            }
        }

        override fun onChildDraw(c: Canvas, rv: RecyclerView, vh: RecyclerView.ViewHolder, dX: Float, dY: Float, actionState: Int, active: Boolean) {
            vh.itemView.alpha = if (actionState == ItemTouchHelper.ACTION_STATE_SWIPE) 1f - (kotlin.math.abs(dX) / rv.width) * 0.6f else 1f
            vh.itemView.isSelected = active && actionState == ItemTouchHelper.ACTION_STATE_DRAG
            super.onChildDraw(c, rv, vh, dX, dY, actionState, active)
        }
    }
}
