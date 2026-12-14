package com.mutty.shoppinglist

import android.content.ContentValues
import org.json.JSONArray
import org.json.JSONObject

/** Whole-app backup as JSON, so lists survive a phone reset or move to a new phone. */
object Backup {
    const val FORMAT = "shopping-list-backup"

    fun export(db: Db): String {
        val root = JSONObject().put("format", FORMAT).put("version", 1).put("created", System.currentTimeMillis())
        val lists = JSONArray()
        db.lists().forEach { l ->
            val items = JSONArray()
            db.items(l.id).forEach { i ->
                items.put(JSONObject().apply {
                    put("name", i.name); put("quantity", i.quantity); put("unit", i.unit); put("note", i.note)
                    put("category", i.category); if (i.price != null) put("price", i.price)
                    put("checked", i.checked); put("position", i.position); put("checkedAt", i.checkedAt)
                })
            }
            lists.put(JSONObject().put("name", l.name).put("position", l.position).put("items", items))
        }
        root.put("lists", lists)
        root.put("categories", JSONArray(db.categories()))
        val hist = JSONArray()
        db.allHistory().forEach { h ->
            hist.put(JSONObject().put("name", h[1]).put("category", h[2]).put("unit", h[3]).put("uses", h[4]).put("lastUsed", h[5]))
        }
        root.put("history", hist)
        return root.toString(1)
    }

    /** Replaces everything with the backup. Returns the number of lists restored. Throws if the file is not a backup. */
    fun import(db: Db, json: String): Int {
        val root = JSONObject(json)
        require(root.optString("format") == FORMAT) { "This file is not a Shopping List backup." }
        val lists = root.getJSONArray("lists")
        db.transaction {
            db.wipeAll()
            val cats = root.optJSONArray("categories") ?: JSONArray()
            for (i in 0 until cats.length()) {
                db.rawInsert("categories", ContentValues().apply { put("name", cats.getString(i)); put("position", i) })
            }
            for (i in 0 until lists.length()) {
                val l = lists.getJSONObject(i)
                val id = db.createList(l.getString("name"))
                val items = l.optJSONArray("items") ?: JSONArray()
                for (j in 0 until items.length()) {
                    val o = items.getJSONObject(j)
                    db.insertItem(Item(
                        id = 0, listId = id, name = o.getString("name"), quantity = o.optDouble("quantity", 1.0),
                        unit = o.optString("unit"), note = o.optString("note"), category = o.optString("category"),
                        price = if (o.has("price")) o.getDouble("price") else null, checked = o.optBoolean("checked"),
                        position = o.optInt("position", j), checkedAt = o.optLong("checkedAt"),
                    ))
                }
            }
            val hist = root.optJSONArray("history") ?: JSONArray()
            for (i in 0 until hist.length()) {
                val h = hist.getJSONObject(i)
                val name = h.getString("name")
                db.rawInsert("history", ContentValues().apply {
                    put("key", name.trim().lowercase()); put("name", name); put("category", h.optString("category"))
                    put("unit", h.optString("unit")); put("uses", h.optInt("uses", 1)); put("last_used", h.optLong("lastUsed"))
                })
            }
            if (lists.length() == 0) db.createList("Groceries")
        }
        return lists.length()
    }
}
