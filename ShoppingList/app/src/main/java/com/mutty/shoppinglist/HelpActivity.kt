package com.mutty.shoppinglist

class HelpActivity : SimpleScreen() {
    override val screenTitle = "Help"
    override val primaryLabel = "Got it"
    override fun onPrimary() = finish()

    override fun buildRows(): List<SimpleRow> = listOf(
        SimpleRow("h0", "Keypad", header = true),
        SimpleRow("k1", "OK", "Check an item off, or put it back"),
        SimpleRow("k2", "Hold OK, # or ▶", "Item options: edit, quantity, aisle, move, delete"),
        SimpleRow("k3", "Any letter or number", "Start adding an item"),
        SimpleRow("k4", "*", "Switch lists"),
        SimpleRow("k5", "Menu key", "Share, uncheck all, sort, settings"),
        SimpleRow("k6", "Moving an item", "Press # then Move up or down. Use ▲ ▼ (or 2 and 8), then OK"),
        SimpleRow("k7", "Back", "Clears the add box first, then leaves"),
        SimpleRow("h1", "Touch", header = true),
        SimpleRow("t1", "Tap", "Check off"),
        SimpleRow("t2", "Drag the ≡ handle", "Reorder. Drop under another aisle to change its aisle"),
        SimpleRow("t3", "Swipe right", "Check off"),
        SimpleRow("t4", "Swipe left", "Delete, with Undo"),
        SimpleRow("t5", "Press and hold", "Item options"),
        SimpleRow("h2", "Adding", header = true),
        SimpleRow("a1", "2 milk", "Adds milk ×2"),
        SimpleRow("a2", "1.5 kg flour", "Adds flour with a unit"),
        SimpleRow("a3", "milk, eggs, bread", "Adds three items at once"),
        SimpleRow("a4", "Aisles", "Items go into an aisle by themselves. Change one and the app remembers"),
        SimpleRow("h3", "Good to know", header = true),
        SimpleRow("g1", "Opens where you left off", "The app always reopens your last list"),
        SimpleRow("g2", "Undo", "Deleting, sorting and unchecking all can be undone from the bar at the bottom"),
        SimpleRow("g3", "Text size", "Settings has extra text sizes on top of the phone's own"),
    )

    override fun onRowClick(row: SimpleRow) {}
}
