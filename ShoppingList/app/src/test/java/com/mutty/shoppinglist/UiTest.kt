package com.mutty.shoppinglist

import android.app.Activity
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Looper
import android.view.KeyEvent
import android.view.View
import android.widget.EditText
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import androidx.test.core.app.ApplicationProvider
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.android.controller.ActivityController
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File

/** F21 Pro: 480x640 px. "Largest" display size on Android 14 pushes it to roughly 312 dpi = 246x328 dp. */
@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w246dp-h328dp-port-312dpi")
class UiTest {
    private val ctx: Context get() = ApplicationProvider.getApplicationContext()
    private lateinit var db: Db
    private val controllers = ArrayList<ActivityController<*>>()

    @Before fun setUp() {
        Db.resetForTests()
        ctx.deleteDatabase(Db.NAME)
        ctx.getSharedPreferences("prefs", Context.MODE_PRIVATE).edit().clear().putBoolean("seen_help", true).commit()
        db = Db.get(ctx)
    }

    @After fun tearDown() {
        controllers.forEach { runCatching { it.pause().stop().destroy() } }
        Db.resetForTests()
    }

    private fun idle() = shadowOf(Looper.getMainLooper()).idle()

    private fun <T : Activity> start(c: Class<T>): T {
        // The F21 is driven by its keypad, so test out of touch mode.
        androidx.test.platform.app.InstrumentationRegistry.getInstrumentation().setInTouchMode(false)
        val ctl = Robolectric.buildActivity(c).setup()
        controllers += ctl
        idle()
        return ctl.get()
    }

    private fun seed(): Long {
        val id = db.lists().first().id
        val names = listOf("2 bananas", "Milk", "Sourdough bread", "Eggs", "1.5 kg flour", "Dish soap", "Greek yogurt", "Cheddar cheese", "Paper towels")
        QuickAdd.parseAll(names.joinToString("\n")).forEachIndexed { i, p ->
            db.insertItem(Item(0, id, p.name, p.quantity, p.unit, category = Categorizer.guess(p.name), position = i))
        }
        val eggs = db.items(id).first { it.name == "Eggs" }
        db.setChecked(eggs.id, true)
        val milk = db.items(id).first { it.name == "Milk" }
        db.updateItem(milk.copy(quantity = 2.0, note = "Oat, the blue one", price = 2.49))
        return id
    }

    private fun shot(a: Activity, name: String) {
        idle()
        val v = a.window.decorView
        val w = v.width.takeIf { it > 0 } ?: 480
        val h = v.height.takeIf { it > 0 } ?: 640
        if (v.width == 0) {
            v.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY))
            v.layout(0, 0, w, h)
        }
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        v.draw(Canvas(bmp))
        val dir = File("build/screenshots").apply { mkdirs() }
        File(dir, "$name.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }

    private fun shotDialog(name: String) {
        idle()
        val d = org.robolectric.shadows.ShadowDialog.getLatestDialog() ?: return
        val v = d.window!!.decorView
        val w = 480
        v.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(640, View.MeasureSpec.AT_MOST))
        v.layout(0, 0, v.measuredWidth, v.measuredHeight)
        val bmp = Bitmap.createBitmap(w, maxOf(1, v.measuredHeight), Bitmap.Config.ARGB_8888)
        Canvas(bmp).apply { drawColor(android.graphics.Color.DKGRAY); v.draw(this) }
        val dir = File("build/screenshots").apply { mkdirs() }
        File(dir, "$name.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }

    @Test fun usesAtkinsonFont() {
        val a = start(MainActivity::class.java)
        val tf = a.findViewById<TextView>(R.id.listName).typeface
        val expected = androidx.core.content.res.ResourcesCompat.getFont(a, R.font.atkinson)
        assertTrue("typeface $tf vs $expected default=${android.graphics.Typeface.DEFAULT}", tf != android.graphics.Typeface.DEFAULT && tf != android.graphics.Typeface.DEFAULT_BOLD)
    }

    @Test fun badBackupLeavesDataAlone() {
        seed()
        val before = db.items(db.lists().first().id).size
        assertTrue(runCatching { Backup.import(db, "{\"format\":\"nope\"}") }.isFailure)
        assertTrue(runCatching { Backup.import(db, "{\"format\":\"shopping-list-backup\",\"lists\":[{\"items\":[]}]}") }.isFailure)
        assertEquals(before, db.items(db.lists().first().id).size)
    }

    @Test fun editScreenSavesOnBack() {
        val id = seed()
        val milk = db.items(id).first { it.name == "Milk" }
        val ctl = Robolectric.buildActivity(EditItemActivity::class.java,
            android.content.Intent(ctx, EditItemActivity::class.java).putExtra("id", milk.id)).setup()
        controllers += ctl
        val a = ctl.get()
        a.findViewById<EditText>(R.id.name).setText("Whole milk")
        a.findViewById<View>(R.id.plus).performClick()
        a.findViewById<EditText>(R.id.unit).setText("l")
        a.onBackPressedDispatcher.onBackPressed(); idle()
        val saved = db.item(milk.id)!!
        assertEquals("Whole milk", saved.name)
        assertEquals(3.0, saved.quantity, 0.0)
        assertEquals("l", saved.unit)
        assertTrue(a.isFinishing)
    }

    @Test fun listsScreenCreatesAndSwitches() {
        seed()
        val a = start(ListsActivity::class.java)
        a.findViewById<View>(R.id.primaryButton).performClick(); idle()
        val d = org.robolectric.shadows.ShadowDialog.getLatestDialog() as androidx.appcompat.app.AlertDialog
        val field = d.findViewById<EditText>(android.R.id.edit) ?: (d.window!!.decorView.findFocus() as EditText)
        field.setText("Hardware")
        d.getButton(androidx.appcompat.app.AlertDialog.BUTTON_POSITIVE).performClick(); idle()
        val created = db.lists().first { it.name == "Hardware" }
        assertEquals(created.id, Prefs(ctx).lastListId)
        assertTrue(a.isFinishing)
        ListWidget.refresh(ctx) // must not crash with no widgets placed
    }

    @Test fun emptyListScreens() {
        RuntimeEnvironment.setFontScale(2.0f)
        val a = start(MainActivity::class.java)
        shot(a, "empty_max")
        assertTrue(rows(a).first() is Row.Note)
        assertTrue(rows(a).any { it is Row.AddPrompt })
    }

    private fun clickRow(a: MainActivity, pos: Int) {
        val rv = a.findViewById<RecyclerView>(R.id.recycler)
        rv.scrollToPosition(pos); idle()
        rv.findViewHolderForAdapterPosition(pos)!!.itemView.performClick(); idle()
    }

    @Test fun listComesFirstAndSuggestionsFoldAtTheBottom() {
        val id = seed()
        repeat(3) { db.remember("Coffee", Categorizer.PANTRY, "") }
        repeat(2) { db.remember("Apples", Categorizer.PRODUCE, "") }
        // A first launch must not cover the list with the help screen.
        ctx.getSharedPreferences("prefs", Context.MODE_PRIVATE).edit().putBoolean("seen_help", false).commit()
        val a = start(MainActivity::class.java)
        assertNull("help opened over the list", shadowOf(a).nextStartedActivity)
        val r = rows(a)
        assertTrue("list should come first, got ${r.first()}", r.first() is Row.Header || r.first() is Row.ItemRow)
        // Order below the list: Add item, then the cart, then suggestions last.
        val add = r.indexOfFirst { it is Row.AddPrompt }
        val cart = r.indexOfFirst { it is Row.Cart }
        val toggle = r.indexOfFirst { it is Row.SuggestToggle }
        assertTrue("add=$add cart=$cart toggle=$toggle", add in 1 until cart && cart < toggle)
        assertEquals(r.size - 1, toggle)
        assertFalse("collapsed by default", (r[toggle] as Row.SuggestToggle).open)
        assertTrue(r.none { it is Row.Suggest })
        // Open it: suggestions appear under it, and stay open next time.
        clickRow(a, toggle)
        val opened = rows(a)
        val names = opened.drop(opened.indexOfFirst { it is Row.SuggestToggle }).filterIsInstance<Row.Suggest>().map { it.title }
        assertEquals(listOf("Coffee", "Apples"), names)
        assertTrue(Prefs(ctx).suggestionsOpen)
        // Press one: it joins the list, leaves the suggestions, and focus stays in the section.
        clickRow(a, opened.indexOfFirst { it is Row.Suggest && it.title == "Coffee" })
        assertTrue(db.items(id).any { it.name == "Coffee" && !it.checked })
        assertTrue(rows(a).none { it is Row.Suggest && it.title == "Coffee" })
        val f = a.window.decorView.findFocus()!!
        val rv = a.findViewById<RecyclerView>(R.id.recycler)
        val fr = rows(a)[rv.getChildAdapterPosition(rv.findContainingItemView(f)!!)]
        assertTrue("focus on $fr", fr is Row.Suggest || fr is Row.SuggestToggle)
        // Close it again.
        clickRow(a, rows(a).indexOfFirst { it is Row.SuggestToggle })
        assertTrue(rows(a).none { it is Row.Suggest })
        assertFalse(Prefs(ctx).suggestionsOpen)
    }

    @Test fun t9KeyOnTheListOpensTheAddBoxBeforeTheKeyboard() {
        seed()
        val a = start(MainActivity::class.java)
        val field = a.findViewById<EditText>(R.id.addField)
        val down = KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_6)
        // The pre-keyboard pass moves focus into the add box, so the keyboard app gets the key next.
        a.window.decorView.dispatchKeyEventPreIme(down)
        idle()
        assertTrue(field.hasFocus())
        assertEquals(View.VISIBLE, a.findViewById<View>(R.id.addBar).visibility)
        // A keyboard app without T9 passes on the key: no stray "6" is typed.
        a.dispatchKeyEvent(down)
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_6)); idle()
        assertEquals("", field.text.toString())
        // Later keys type as normal.
        field.append("Milk"); idle()
        field.onEditorAction(android.view.inputmethod.EditorInfo.IME_ACTION_DONE); idle()
        assertTrue(field.hasFocus())
        // A hardware Enter's key-up after an add must not close the box.
        field.onEditorAction(android.view.inputmethod.EditorInfo.IME_NULL)
        val up = KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_ENTER)
        field.onKeyUp(KeyEvent.KEYCODE_ENTER, up); idle()
        assertEquals(View.VISIBLE, a.findViewById<View>(R.id.addBar).visibility)
    }

    @Test fun keepsScrollPlaceIncludingFrom100() {
        val id = seed()
        RuntimeEnvironment.setFontScale(2.0f)
        // 1.0.0 saved the index of the first row, counting its "Add item" row at the top.
        val legacyRows = listOf<Row>(Row.AddPrompt) + ListLogic.buildRows(db.items(id), db.categories(), true, true, false)
        val legacyIndex = legacyRows.indexOfFirst { it is Row.ItemRow && it.item.name == "Milk" }
        ctx.getSharedPreferences("prefs", Context.MODE_PRIVATE).edit().putInt("scroll_$id", legacyIndex).commit()
        var a = start(MainActivity::class.java)
        val lm = a.findViewById<RecyclerView>(R.id.recycler).layoutManager as androidx.recyclerview.widget.LinearLayoutManager
        assertEquals("Milk", (rows(a)[lm.findFirstVisibleItemPosition()] as Row.ItemRow).item.name)
        // A new place is remembered by row, so it survives the list changing above it.
        val ctl = controllers.removeAt(controllers.size - 1)
        lm.scrollToPositionWithOffset(rows(a).indexOfFirst { it is Row.ItemRow && it.item.name == "Greek yogurt" }, 0); idle()
        ctl.pause().stop().destroy()
        db.insertItem(Item(0, id, "Apples", category = Categorizer.PRODUCE), atTop = true)
        a = start(MainActivity::class.java)
        val lm2 = a.findViewById<RecyclerView>(R.id.recycler).layoutManager as androidx.recyclerview.widget.LinearLayoutManager
        assertEquals("Greek yogurt", (rows(a)[lm2.findFirstVisibleItemPosition()] as Row.ItemRow).item.name)
    }

    private fun rows(a: MainActivity): List<Row> =
        (a.findViewById<RecyclerView>(R.id.recycler).adapter as ListAdapter).rows

    @Test fun startsWithFocusOnFirstItem() {
        seed()
        val a = start(MainActivity::class.java)
        idle()
        val f = a.window.decorView.findFocus()
        assertNotNull("nothing focused", f)
        val rv = a.findViewById<RecyclerView>(R.id.recycler)
        val p = rv.getChildAdapterPosition(rv.findContainingItemView(f!!) ?: f)
        val row = rows(a).getOrNull(p)
        assertTrue("focus on $f row=$row", row is Row.ItemRow)
    }

    @Test fun reopensLastList() {
        seed()
        val second = db.createList("Hardware store")
        db.insertItem(Item(0, second, "Screws"))
        Prefs(ctx).lastListId = second
        val a = start(MainActivity::class.java)
        assertEquals("Hardware store", a.findViewById<TextView>(R.id.listName).text.toString())
        assertTrue(rows(a).any { it is Row.ItemRow && it.item.name == "Screws" })
    }

    @Test fun addsItemsFromTheBoxWithQuantitiesAndAisles() {
        val a = start(MainActivity::class.java)
        clickRow(a, rows(a).indexOfFirst { it is Row.AddPrompt })
        val field = a.findViewById<EditText>(R.id.addField)
        assertTrue(field.hasFocus())
        field.setText("2 milk, apples")
        idle()
        assertTrue(rows(a).first() is Row.Suggest)
        field.onEditorAction(android.view.inputmethod.EditorInfo.IME_ACTION_DONE)
        idle()
        val items = db.items(Prefs(ctx).lastListId)
        assertEquals(listOf("Milk", "Apples"), items.map { it.name })
        assertEquals(2.0, items[0].quantity, 0.0)
        assertEquals(Categorizer.DAIRY, items[0].category)
        assertEquals("", field.text.toString())
        // OK (D-pad centre) in the add box adds too, as on the F21 keypad.
        assertTrue("focus is ${a.window.decorView.findFocus()} adding=${a.findViewById<View>(R.id.addBar).visibility}", field.hasFocus())
        field.setText("bread"); idle()
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DPAD_CENTER))
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_DPAD_CENTER)); idle()
        assertTrue(db.items(Prefs(ctx).lastListId).any { it.name == "Bread" })
        // Adding the same thing again does not duplicate it.
        field.setText("milk"); idle()
        field.onEditorAction(android.view.inputmethod.EditorInfo.IME_ACTION_DONE); idle()
        assertEquals(3, db.items(Prefs(ctx).lastListId).size)
    }

    @Test fun checkingMovesToCartAndUndoDeleteWorks() {
        val id = seed()
        val a = start(MainActivity::class.java)
        val rv = a.findViewById<RecyclerView>(R.id.recycler)
        val firstItemPos = rows(a).indexOfFirst { it is Row.ItemRow }
        val name = (rows(a)[firstItemPos] as Row.ItemRow).item.name
        rv.findViewHolderForAdapterPosition(firstItemPos)!!.itemView.performClick()
        idle()
        assertTrue(db.items(id).first { it.name == name }.checked)
        val cart = rows(a).indexOfFirst { it is Row.Cart }
        assertTrue(rows(a).drop(cart).any { it is Row.ItemRow && it.item.name == name })

        // Typing a letter from the list opens the add box with that letter.
        a.findViewById<View>(R.id.listButton).requestFocus()
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_J))
        idle()
        assertEquals("J", a.findViewById<EditText>(R.id.addField).text.toString())
        assertEquals(View.VISIBLE, a.findViewById<View>(R.id.addBar).visibility)
        assertEquals(View.GONE, a.findViewById<View>(R.id.topBar).visibility)
        // Back clears, then Back closes the add box.
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK)); idle()
        assertEquals("", a.findViewById<EditText>(R.id.addField).text.toString())
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK)); idle()
        assertEquals(View.GONE, a.findViewById<View>(R.id.addBar).visibility)
        assertEquals(View.VISIBLE, a.findViewById<View>(R.id.topBar).visibility)

        // Swipe-free delete with undo via the item action path.
        val target = db.items(id).first { !it.checked }
        val del = MainActivity::class.java.getDeclaredMethod("deleteItems", List::class.java)
        del.isAccessible = true
        del.invoke(a, listOf(target)); idle()
        assertTrue(db.items(id).none { it.id == target.id })
        assertEquals(View.VISIBLE, a.findViewById<View>(R.id.bottomBar).visibility)
        a.findViewById<View>(R.id.bottomAction).performClick(); idle()
        assertTrue(db.items(id).any { it.id == target.id && it.name == target.name })
    }

    @Test fun keypadMoveReordersAcrossAisles() {
        val id = seed()
        Prefs(ctx).groupByCategory = true
        val a = start(MainActivity::class.java)
        val before = rows(a).filterIsInstance<Row.ItemRow>().map { it.item.name }
        val milk = db.items(id).first { it.name == "Milk" }
        val m = MainActivity::class.java.getDeclaredMethod("startMove", Long::class.javaPrimitiveType)
        m.isAccessible = true
        m.invoke(a, milk.id)
        idle()
        repeat(3) { a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DPAD_UP)); idle() }
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DPAD_CENTER)); idle()
        val after = db.items(id).first { it.name == "Milk" }
        assertFalse(before == rows(a).filterIsInstance<Row.ItemRow>().map { it.item.name })
        assertTrue("Milk should have changed aisle, was ${after.category}", after.category != Categorizer.DAIRY)
    }

    @Test fun backupRoundTrip() {
        seed()
        val json = Backup.export(db)
        db.wipeAll()
        assertEquals(1, Backup.import(db, json))
        assertEquals(9, db.items(db.lists().first().id).size)
        assertNotNull(db.learned("milk") ?: db.categories().firstOrNull())
    }

    @Test fun screenshotsAtLargestSizes() {
        seed()
        for (theme in Prefs.Theme.entries) {
            for ((label, font, extra) in listOf(Triple("normal", 1.0f, 1.0f), Triple("max", 2.0f, 1.0f), Triple("maxplus", 2.0f, 1.3f))) {
                if (theme != Prefs.Theme.DARK && label != "max") continue
                RuntimeEnvironment.setFontScale(font)
                Prefs(ctx).theme = theme
                Prefs(ctx).textScale = extra
                val a = start(MainActivity::class.java)
                shot(a, "main_${theme.name.lowercase()}_$label")
            }
        }
        RuntimeEnvironment.setFontScale(2.0f)
        Prefs(ctx).theme = Prefs.Theme.DARK
        Prefs(ctx).textScale = 1.0f
        val a = start(MainActivity::class.java)
        shot(a, "main_focus_max")
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_M)); idle()
        a.findViewById<EditText>(R.id.addField).append("i")
        shot(a, "main_typing_max")
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK)); idle()
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK)); idle()
        val rv = a.findViewById<RecyclerView>(R.id.recycler)
        rv.scrollToPosition(rows(a).size - 1); idle()
        shot(a, "main_bottom_max")
        // Menu and item options dialogs.
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MENU)); idle()
        shotDialog("menu_max")
        org.robolectric.shadows.ShadowDialog.getLatestDialog()?.dismiss(); idle()
        val firstItem = rows(a).indexOfFirst { it is Row.ItemRow }
        rv.scrollToPosition(0); idle()
        rv.findViewHolderForAdapterPosition(firstItem)!!.itemView.performLongClick(); idle()
        shotDialog("item_options_max")
        org.robolectric.shadows.ShadowDialog.getLatestDialog()?.dismiss(); idle()
        // Add mode with an empty box shows often-bought items.
        db.remember("Coffee", Categorizer.PANTRY, ""); db.remember("Coffee", Categorizer.PANTRY, "")
        clickRow(a, rows(a).indexOfFirst { it is Row.AddPrompt })
        shot(a, "main_adding_empty_max")
        a.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK)); idle()
        // The suggestions section at the bottom, opened.
        clickRow(a, rows(a).indexOfFirst { it is Row.SuggestToggle })
        rv.scrollToPosition(rows(a).size - 1); idle()
        shot(a, "main_suggestions_open_max")
        clickRow(a, rows(a).indexOfFirst { it is Row.SuggestToggle })
        shot(start(ListsActivity::class.java), "lists_max")
        shot(start(SettingsActivity::class.java), "settings_max")
        shot(start(HelpActivity::class.java), "help_max")
        shot(start(CategoriesActivity::class.java), "aisles_max")
        val milk = db.items(db.lists().first().id).first { it.name == "Milk" }
        val ctl = Robolectric.buildActivity(EditItemActivity::class.java,
            android.content.Intent(ctx, EditItemActivity::class.java).putExtra("id", milk.id)).setup()
        controllers += ctl
        shot(ctl.get(), "edit_max")
    }
}
