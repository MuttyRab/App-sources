package com.mutty.shoppinglist

import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper

class Db private constructor(context: Context) :
    SQLiteOpenHelper(context.applicationContext, NAME, null, VERSION) {

    companion object {
        const val NAME = "shopping.db"
        const val VERSION = 1

        @Volatile private var instance: Db? = null
        fun get(context: Context): Db =
            instance ?: synchronized(this) { instance ?: Db(context).also { instance = it } }

        /** Tests only. */
        fun resetForTests() { instance?.close(); instance = null }
    }

    override fun onConfigure(db: SQLiteDatabase) {
        db.setForeignKeyConstraintsEnabled(true)
    }

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(
            """CREATE TABLE lists(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                position INTEGER NOT NULL DEFAULT 0,
                created INTEGER NOT NULL DEFAULT 0)"""
        )
        db.execSQL(
            """CREATE TABLE items(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                list_id INTEGER NOT NULL REFERENCES lists(id) ON DELETE CASCADE,
                name TEXT NOT NULL,
                quantity REAL NOT NULL DEFAULT 1,
                unit TEXT NOT NULL DEFAULT '',
                note TEXT NOT NULL DEFAULT '',
                category TEXT NOT NULL DEFAULT '',
                price REAL,
                checked INTEGER NOT NULL DEFAULT 0,
                position INTEGER NOT NULL DEFAULT 0,
                checked_at INTEGER NOT NULL DEFAULT 0)"""
        )
        db.execSQL("CREATE INDEX items_list ON items(list_id)")
        db.execSQL("CREATE TABLE categories(name TEXT PRIMARY KEY, position INTEGER NOT NULL DEFAULT 0)")
        db.execSQL(
            """CREATE TABLE history(
                key TEXT PRIMARY KEY,
                name TEXT NOT NULL,
                category TEXT NOT NULL DEFAULT '',
                unit TEXT NOT NULL DEFAULT '',
                uses INTEGER NOT NULL DEFAULT 0,
                last_used INTEGER NOT NULL DEFAULT 0)"""
        )
        Categorizer.DEFAULT_ORDER.forEachIndexed { i, c ->
            db.insert("categories", null, ContentValues().apply { put("name", c); put("position", i) })
        }
        db.insert("lists", null, ContentValues().apply {
            put("name", "Groceries"); put("position", 0); put("created", System.currentTimeMillis())
        })
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {}

    private inline fun <T> Cursor.mapAll(f: (Cursor) -> T): List<T> = use { c ->
        val out = ArrayList<T>(c.count)
        while (c.moveToNext()) out += f(c)
        out
    }

    private inline fun <T> tx(block: SQLiteDatabase.() -> T): T {
        val db = writableDatabase
        db.beginTransaction()
        try {
            val r = db.block()
            db.setTransactionSuccessful()
            return r
        } finally {
            db.endTransaction()
        }
    }

    // ---------- Lists ----------

    fun lists(): List<ShopList> = readableDatabase.rawQuery(
        """SELECT l.id, l.name, l.position,
                  (SELECT COUNT(*) FROM items i WHERE i.list_id = l.id),
                  (SELECT COUNT(*) FROM items i WHERE i.list_id = l.id AND i.checked = 0)
           FROM lists l ORDER BY l.position, l.id""", null
    ).mapAll { ShopList(it.getLong(0), it.getString(1), it.getInt(2), it.getInt(3), it.getInt(4)) }

    fun list(id: Long): ShopList? = lists().firstOrNull { it.id == id }

    fun createList(name: String): Long {
        val pos = (readableDatabase.rawQuery("SELECT COALESCE(MAX(position), -1) + 1 FROM lists", null)
            .mapAll { it.getInt(0) }.firstOrNull() ?: 0)
        return writableDatabase.insert("lists", null, ContentValues().apply {
            put("name", name.trim()); put("position", pos); put("created", System.currentTimeMillis())
        })
    }

    fun renameList(id: Long, name: String) {
        writableDatabase.update("lists", ContentValues().apply { put("name", name.trim()) }, "id=?", arrayOf("$id"))
    }

    fun deleteList(id: Long) = tx {
        delete("items", "list_id=?", arrayOf("$id"))
        delete("lists", "id=?", arrayOf("$id"))
    }

    fun duplicateList(id: Long, newName: String, uncheck: Boolean = true): Long = tx {
        val newId = createList(newName)
        items(id).forEach { insertItem(it.copy(id = 0, listId = newId, checked = if (uncheck) false else it.checked)) }
        newId
    }

    fun reorderLists(idsInOrder: List<Long>) = tx {
        idsInOrder.forEachIndexed { i, id ->
            update("lists", ContentValues().apply { put("position", i) }, "id=?", arrayOf("$id"))
        }
    }

    // ---------- Items ----------

    private fun itemFrom(c: Cursor) = Item(
        id = c.getLong(0), listId = c.getLong(1), name = c.getString(2), quantity = c.getDouble(3),
        unit = c.getString(4), note = c.getString(5), category = c.getString(6),
        price = if (c.isNull(7)) null else c.getDouble(7), checked = c.getInt(8) != 0,
        position = c.getInt(9), checkedAt = c.getLong(10),
    )

    private val itemCols = "id, list_id, name, quantity, unit, note, category, price, checked, position, checked_at"

    fun items(listId: Long): List<Item> = readableDatabase.rawQuery(
        "SELECT $itemCols FROM items WHERE list_id=? ORDER BY position, id", arrayOf("$listId")
    ).mapAll(::itemFrom)

    fun item(id: Long): Item? = readableDatabase.rawQuery(
        "SELECT $itemCols FROM items WHERE id=?", arrayOf("$id")
    ).mapAll(::itemFrom).firstOrNull()

    private fun values(it: Item, includeId: Boolean) = ContentValues().apply {
        if (includeId && it.id > 0) put("id", it.id)
        put("list_id", it.listId); put("name", it.name.trim()); put("quantity", it.quantity)
        put("unit", it.unit.trim()); put("note", it.note.trim()); put("category", it.category.trim())
        if (it.price == null) putNull("price") else put("price", it.price)
        put("checked", if (it.checked) 1 else 0); put("position", it.position); put("checked_at", it.checkedAt)
    }

    /** Inserts at the given position (or the top when position < 0), shifting others down. */
    fun insertItem(item: Item, atTop: Boolean = false): Long = tx {
        val pos = if (atTop) {
            execSQL("UPDATE items SET position = position + 1 WHERE list_id=?", arrayOf(item.listId))
            0
        } else if (item.id > 0) item.position else {
            rawQuery("SELECT COALESCE(MAX(position), -1) + 1 FROM items WHERE list_id=?", arrayOf("${item.listId}"))
                .use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }
        }
        insertOrThrow("items", null, values(item.copy(position = pos), includeId = true))
    }

    /** Restores items exactly as they were (used by Undo). */
    fun restoreItems(items: List<Item>) = tx {
        items.forEach { insertWithOnConflict("items", null, values(it, true), SQLiteDatabase.CONFLICT_REPLACE) }
    }

    fun updateItem(item: Item) {
        writableDatabase.update("items", values(item, false), "id=?", arrayOf("${item.id}"))
    }

    fun setChecked(id: Long, checked: Boolean) {
        writableDatabase.update("items", ContentValues().apply {
            put("checked", if (checked) 1 else 0)
            put("checked_at", if (checked) System.currentTimeMillis() else 0L)
        }, "id=?", arrayOf("$id"))
    }

    fun deleteItems(ids: Collection<Long>) = tx {
        ids.forEach { delete("items", "id=?", arrayOf("$it")) }
    }

    fun uncheckAll(listId: Long) {
        writableDatabase.update("items", ContentValues().apply { put("checked", 0); put("checked_at", 0L) },
            "list_id=?", arrayOf("$listId"))
    }

    /** Saves a new order (and category, when grouped) for a set of items. */
    fun saveOrder(items: List<Item>) = tx {
        items.forEachIndexed { i, it ->
            update("items", ContentValues().apply { put("position", i); put("category", it.category) },
                "id=?", arrayOf("${it.id}"))
        }
    }

    fun moveItemToList(id: Long, listId: Long) = tx {
        val pos = rawQuery("SELECT COALESCE(MAX(position), -1) + 1 FROM items WHERE list_id=?", arrayOf("$listId"))
            .use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }
        update("items", ContentValues().apply { put("list_id", listId); put("position", pos) }, "id=?", arrayOf("$id"))
    }

    // ---------- Categories ----------

    fun categories(): List<String> =
        readableDatabase.rawQuery("SELECT name FROM categories ORDER BY position, name", null).mapAll { it.getString(0) }

    fun addCategory(name: String) {
        val n = name.trim()
        if (n.isEmpty()) return
        val pos = readableDatabase.rawQuery("SELECT COALESCE(MAX(position), -1) + 1 FROM categories", null)
            .use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }
        writableDatabase.insertWithOnConflict("categories", null,
            ContentValues().apply { put("name", n); put("position", pos) }, SQLiteDatabase.CONFLICT_IGNORE)
    }

    fun ensureCategory(name: String) { if (name.isNotBlank() && name !in categories()) addCategory(name) }

    fun renameCategory(old: String, new: String) = tx {
        val n = new.trim()
        if (n.isEmpty() || n == old) return@tx
        val exists = rawQuery("SELECT 1 FROM categories WHERE name=?", arrayOf(n)).use { it.count > 0 }
        if (exists) delete("categories", "name=?", arrayOf(old))
        else update("categories", ContentValues().apply { put("name", n) }, "name=?", arrayOf(old))
        update("items", ContentValues().apply { put("category", n) }, "category=?", arrayOf(old))
        update("history", ContentValues().apply { put("category", n) }, "category=?", arrayOf(old))
    }

    fun deleteCategory(name: String) = tx {
        delete("categories", "name=?", arrayOf(name))
        update("items", ContentValues().apply { put("category", "") }, "category=?", arrayOf(name))
        update("history", ContentValues().apply { put("category", "") }, "category=?", arrayOf(name))
    }

    fun reorderCategories(names: List<String>) = tx {
        names.forEachIndexed { i, n ->
            update("categories", ContentValues().apply { put("position", i) }, "name=?", arrayOf(n))
        }
    }

    // ---------- History (autocomplete + learned categories) ----------

    fun remember(name: String, category: String, unit: String) {
        val key = name.trim().lowercase()
        if (key.isEmpty()) return
        val db = writableDatabase
        val now = System.currentTimeMillis()
        val updated = db.compileStatement(
            "UPDATE history SET name=?, category=?, unit=?, uses=uses+1, last_used=? WHERE key=?"
        ).apply {
            bindString(1, name.trim()); bindString(2, category); bindString(3, unit); bindLong(4, now); bindString(5, key)
        }.executeUpdateDelete()
        if (updated == 0) {
            db.insert("history", null, ContentValues().apply {
                put("key", key); put("name", name.trim()); put("category", category); put("unit", unit)
                put("uses", 1); put("last_used", now)
            })
        }
    }

    /** Updates the learned category for a name without counting a use. */
    fun learnCategory(name: String, category: String) {
        val key = name.trim().lowercase()
        val n = writableDatabase.update("history", ContentValues().apply { put("category", category) }, "key=?", arrayOf(key))
        if (n == 0) remember(name, category, "")
    }

    fun learned(name: String): Suggestion? = readableDatabase.rawQuery(
        "SELECT name, category, unit FROM history WHERE key=?", arrayOf(name.trim().lowercase())
    ).mapAll { Suggestion(it.getString(0), it.getString(1), it.getString(2)) }.firstOrNull()

    fun suggestions(prefix: String, limit: Int = 8): List<Suggestion> {
        val p = prefix.trim().lowercase()
        if (p.isEmpty()) return emptyList()
        val esc = p.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        return readableDatabase.rawQuery(
            """SELECT name, category, unit FROM history
               WHERE key LIKE ? ESCAPE '\' OR key LIKE ? ESCAPE '\'
               ORDER BY (key LIKE ? ESCAPE '\') DESC, uses DESC, last_used DESC LIMIT ?""",
            arrayOf("$esc%", "% $esc%", "$esc%", "$limit")
        ).mapAll { Suggestion(it.getString(0), it.getString(1), it.getString(2)) }
    }

    /** Most-used items, for quick adding. */
    fun frequent(limit: Int): List<Suggestion> = readableDatabase.rawQuery(
        "SELECT name, category, unit FROM history WHERE uses > 0 ORDER BY uses DESC, last_used DESC LIMIT ?", arrayOf("$limit")
    ).mapAll { Suggestion(it.getString(0), it.getString(1), it.getString(2)) }

    fun forget(name: String) {
        writableDatabase.delete("history", "key=?", arrayOf(name.trim().lowercase()))
    }

    fun clearHistory() { writableDatabase.delete("history", null, null) }

    // ---------- Backup ----------

    fun wipeAll() = tx {
        delete("items", null, null); delete("lists", null, null)
        delete("categories", null, null); delete("history", null, null)
    }

    fun rawInsert(table: String, v: ContentValues) { writableDatabase.insertOrThrow(table, null, v) }

    fun allHistory(): List<Array<Any>> = readableDatabase.rawQuery(
        "SELECT key, name, category, unit, uses, last_used FROM history", null
    ).mapAll { arrayOf(it.getString(0), it.getString(1), it.getString(2), it.getString(3), it.getInt(4), it.getLong(5)) }

    fun <T> transaction(block: () -> T): T = tx { block() }
}
