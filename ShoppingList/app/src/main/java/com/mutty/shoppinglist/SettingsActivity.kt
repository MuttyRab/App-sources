package com.mutty.shoppinglist

import android.content.Intent
import android.net.Uri
import androidx.activity.result.contract.ActivityResultContracts
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class SettingsActivity : SimpleScreen() {
    override val screenTitle = "Settings"

    private val sizes = listOf(1.0f to "Phone setting", 1.1f to "Large", 1.2f to "Larger", 1.3f to "Largest")

    private val saveDoc = registerForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri ->
        if (uri != null) writeBackup(uri)
    }
    private val openDoc = registerForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) readBackup(uri)
    }

    private fun onOff(b: Boolean) = if (b) "On" else "Off"

    override fun buildRows(): List<SimpleRow> {
        val p = prefs
        val size = sizes.minByOrNull { kotlin.math.abs(it.first - p.textScale) }!!.second
        return listOf(
            SimpleRow("h1", "Look", header = true),
            SimpleRow("size", "Text size", size),
            SimpleRow("theme", "Colors", when (p.theme) {
                Prefs.Theme.DARK -> "Dark"; Prefs.Theme.LIGHT -> "Light"; Prefs.Theme.CONTRAST -> "Maximum contrast"
            }),
            SimpleRow("h2", "List", header = true),
            SimpleRow("checked", "Checked items", when (p.checkedMode) {
                Prefs.CheckedMode.MOVE_TO_CART -> "Move to In cart"
                Prefs.CheckedMode.KEEP_IN_PLACE -> "Stay, crossed out"
            }),
            SimpleRow("group", "Group by aisle", onOff(p.groupByCategory)),
            SimpleRow("newtop", "New items go", if (p.newItemsOnTop) "On top" else "At the bottom"),
            SimpleRow("prices", "Prices and total", onOff(p.showPrices)),
            SimpleRow("aisles", "Aisles", "Order, rename, add"),
            SimpleRow("h3", "Phone", header = true),
            SimpleRow("screen", "Keep screen on", onOff(p.keepScreenOn)),
            SimpleRow("vibrate", "Vibrate", onOff(p.vibrate)),
            SimpleRow("h4", "Your data", header = true),
            SimpleRow("backup", "Save backup file"),
            SimpleRow("restore", "Restore backup file", "Replaces everything"),
            SimpleRow("history", "Clear suggestions", "Forget past items"),
            SimpleRow("h5", "About", header = true),
            SimpleRow("help", "Help and keys"),
            SimpleRow("about", "Version ${BuildConfig.VERSION_NAME}", "Made for the F21 Pro"),
        )
    }

    override fun onRowClick(row: SimpleRow) {
        val p = prefs
        when (row.key) {
            "size" -> {
                val cur = sizes.indexOfFirst { kotlin.math.abs(it.first - p.textScale) < 0.01f }
                choose("Text size", sizes.map { it.second }, cur.coerceAtLeast(0)) { p.textScale = sizes[it].first; recreate() }
            }
            "theme" -> {
                val opts = listOf("Dark", "Light", "Maximum contrast")
                choose("Colors", opts, p.theme.ordinal) { p.theme = Prefs.Theme.entries[it]; recreate() }
            }
            "checked" -> choose("Checked items", listOf("Move to In cart", "Stay, crossed out"),
                p.checkedMode.ordinal) { p.checkedMode = Prefs.CheckedMode.entries[it]; refresh("checked") }
            "group" -> { p.groupByCategory = !p.groupByCategory; refresh("group") }
            "newtop" -> { p.newItemsOnTop = !p.newItemsOnTop; refresh("newtop") }
            "prices" -> { p.showPrices = !p.showPrices; refresh("prices") }
            "aisles" -> startActivity(Intent(this, CategoriesActivity::class.java))
            "screen" -> { p.keepScreenOn = !p.keepScreenOn; refresh("screen") }
            "vibrate" -> { p.vibrate = !p.vibrate; refresh("vibrate") }
            "backup" -> {
                val stamp = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
                runCatching { saveDoc.launch("shopping-list-$stamp.json") }
                    .onFailure { choose("This phone has no file picker. Share the backup instead?", listOf("Share backup")) { shareBackup() } }
            }
            "restore" -> runCatching { openDoc.launch(arrayOf("application/json", "text/plain", "application/octet-stream")) }
                .onFailure { confirm("No file picker", "This phone can't open files from here.", "OK") {} }
            "history" -> confirm("Clear typing suggestions?", "Items on your lists stay. Only the suggestions are cleared.", "Clear") {
                db.clearHistory(); refresh("history")
            }
            "help" -> startActivity(Intent(this, HelpActivity::class.java))
        }
    }

    private fun shareBackup() {
        val i = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, Backup.export(db))
        startActivity(Intent.createChooser(i, "Share backup"))
    }

    private fun writeBackup(uri: Uri) {
        runCatching {
            contentResolver.openOutputStream(uri, "wt")!!.use { it.write(Backup.export(db).toByteArray()) }
        }.onSuccess { confirm("Backup saved", "Keep this file somewhere safe.", "OK") {} }
            .onFailure { confirm("Backup not saved", it.message ?: "The file could not be written.", "OK") {} }
    }

    private fun readBackup(uri: Uri) {
        val text = runCatching { contentResolver.openInputStream(uri)!!.use { it.readBytes().decodeToString() } }.getOrNull()
        if (text == null) { confirm("Can't read that file", null, "OK") {}; return }
        confirm("Replace everything?", "All current lists will be replaced by the backup.", "Restore") {
            runCatching { Backup.import(db, text) }
                .onSuccess { n ->
                    prefs.lastListId = db.lists().first().id
                    confirm("Restored", "$n lists restored.", "OK") {}
                    refresh()
                }
                .onFailure { confirm("Restore failed", it.message ?: "That file is not a backup.", "OK") {} }
        }
    }
}
