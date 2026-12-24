package com.mutty.shoppinglist

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class LogicTest {
    @Test fun parsesQuantities() {
        fun p(s: String) = QuickAdd.parseOne(s)!!
        assertEquals(QuickAdd.Parsed("Milk", 1.0, "", false), p("milk"))
        assertEquals(QuickAdd.Parsed("Milk", 2.0, "", true), p("2 milk"))
        assertEquals(QuickAdd.Parsed("Milk", 2.0, "", true), p("2x milk"))
        assertEquals(QuickAdd.Parsed("Milk", 2.0, "", true), p("2 x milk"))
        assertEquals(QuickAdd.Parsed("Milk", 3.0, "", true), p("milk x3"))
        assertEquals(QuickAdd.Parsed("Eggs", 12.0, "", true), p("eggs 12"))
        assertEquals(QuickAdd.Parsed("Flour", 1.5, "kg", true), p("1.5 kg flour"))
        assertEquals(QuickAdd.Parsed("Flour", 1.5, "kg", true), p("1,5kg flour"))
        assertEquals(QuickAdd.Parsed("Tomatoes", 2.0, "cans", true), p("2 cans of tomatoes"))
        assertEquals(QuickAdd.Parsed("Milk 2%", 1.0, "", false), p("milk 2%"))
        assertEquals(QuickAdd.Parsed("Bread", 1.0, "", false), p("- bread"))
        assertEquals(QuickAdd.Parsed("Bread", 1.0, "", false), p("☐ bread"))
        assertEquals(QuickAdd.Parsed("Butter", 0.5, "", true), p("1/2 butter"))
        assertEquals(QuickAdd.Parsed("Kg", 2.0, "", true), p("2 kg"))
    }

    @Test fun splitsMany() {
        val r = QuickAdd.parseAll("milk, 2 eggs; bread\n\n- butter")
        assertEquals(listOf("Milk", "Eggs", "Bread", "Butter"), r.map { it.name })
        assertEquals(2.0, r[1].quantity, 0.0)
    }

    @Test fun guessesAisles() {
        assertEquals(Categorizer.DAIRY, Categorizer.guess("Milk"))
        assertEquals(Categorizer.DAIRY, Categorizer.guess("greek yogurt"))
        assertEquals(Categorizer.PRODUCE, Categorizer.guess("Bananas"))
        assertEquals(Categorizer.PRODUCE, Categorizer.guess("banana"))
        assertEquals(Categorizer.HOUSEHOLD, Categorizer.guess("toilet paper"))
        assertEquals(Categorizer.FROZEN, Categorizer.guess("ice cream"))
        assertEquals("", Categorizer.guess("widget"))
    }

    private fun item(id: Long, name: String, cat: String, pos: Int, checked: Boolean = false) =
        Item(id, 1, name, category = cat, position = pos, checked = checked, checkedAt = if (checked) id else 0)

    private val cats = Categorizer.DEFAULT_ORDER

    @Test fun buildsGroupedRowsInAisleOrder() {
        val items = listOf(
            item(1, "Milk", Categorizer.DAIRY, 0), item(2, "Apples", Categorizer.PRODUCE, 1),
            item(3, "Thing", "", 2), item(4, "Eggs", Categorizer.DAIRY, 3, checked = true),
        )
        val rows = ListLogic.buildRows(items, cats, group = true, moveCheckedToCart = true, cartCollapsed = false)
        assertEquals(listOf("h:Produce", "i:2", "h:Dairy & eggs", "i:1", "h:Other", "i:3", "cart", "i:4"), rows.map { it.key })
        val collapsed = ListLogic.buildRows(items, cats, group = true, moveCheckedToCart = true, cartCollapsed = true)
        assertEquals("cart", collapsed.last().key)
    }

    @Test fun flatRowsKeepCheckedInPlace() {
        val items = listOf(item(1, "B", "", 1), item(2, "A", "", 0, checked = true))
        val rows = ListLogic.buildRows(items, cats, group = false, moveCheckedToCart = false, cartCollapsed = false)
        assertEquals(listOf("i:2", "i:1"), rows.map { it.key })
    }

    @Test fun draggingUnderAnotherHeaderChangesAisle() {
        val items = listOf(item(1, "Milk", Categorizer.DAIRY, 0), item(2, "Apples", Categorizer.PRODUCE, 1), item(3, "Pears", Categorizer.PRODUCE, 2))
        val rows = ListLogic.buildRows(items, cats, true, true, false).toMutableList()
        // Produce, Apples, Pears, Dairy, Milk -> move Milk (4) up to 3 (above Dairy header)
        assertEquals(listOf("h:Produce", "i:2", "i:3", "h:Dairy & eggs", "i:1"), rows.map { it.key })
        assertTrue(ListLogic.canMoveTo(rows, 4, 3, true))
        ListLogic.move(rows, 4, 3)
        val out = ListLogic.orderFromRows(rows, true)
        assertEquals(listOf(2L, 3L, 1L), out.map { it.id })
        assertEquals(Categorizer.PRODUCE, out.last().category)
        assertEquals(listOf(0, 1, 2), out.map { it.position })
    }

    @Test fun cannotMoveAboveFirstHeaderOrIntoCart() {
        val items = listOf(item(1, "Milk", Categorizer.DAIRY, 0), item(2, "Eggs", Categorizer.DAIRY, 1, checked = true))
        val rows = ListLogic.buildRows(items, cats, true, true, false)
        assertFalse(ListLogic.canMoveTo(rows, 1, 0, true))
        assertFalse(ListLogic.canMoveTo(rows, 1, 2, true))
        assertFalse(ListLogic.canMoveTo(rows, 3, 1, true)) // checked item can't move up out of the cart
    }

    @Test fun shareTextReadsWell() {
        val items = listOf(item(1, "Milk", Categorizer.DAIRY, 0).copy(quantity = 2.0), item(2, "Eggs", Categorizer.DAIRY, 1, checked = true))
        val t = ListLogic.shareText("Groceries", items, cats, true, includeChecked = false)
        assertEquals("Groceries\n\nDairy & eggs\n- Milk (×2)\n", t)
        val all = ListLogic.shareText("Groceries", items, cats, true, includeChecked = true)
        assertTrue(all.contains("In cart\n✓ Eggs"))
    }

    @Test fun quantityLabels() {
        assertEquals("", Item(1, 1, "a").quantityLabel())
        assertEquals("×3", Item(1, 1, "a", 3.0).quantityLabel())
        assertEquals("1.5 kg", Item(1, 1, "a", 1.5, "kg").quantityLabel())
        assertEquals("1 pack", Item(1, 1, "a", 1.0, "pack").quantityLabel())
    }
}

class SharedImportTest {
    @Test fun readsOwnShareFormat() {
        val shared = ListLogic.shareText("Groceries", listOf(
            Item(1, 1, "Milk", 2.0, note = "Oat, blue", category = Categorizer.DAIRY),
            Item(2, 1, "Flour", 1.5, "kg", category = Categorizer.PANTRY, position = 1),
            Item(3, 1, "Eggs", category = Categorizer.DAIRY, checked = true, position = 2),
        ), Categorizer.DEFAULT_ORDER, true, includeChecked = true)
        val p = QuickAdd.parseShared(shared, Categorizer.DEFAULT_ORDER)
        assertEquals(listOf("Milk", "Flour"), p.map { it.name })
        assertEquals(2.0, p[0].quantity, 0.0)
        assertEquals("Oat, blue", p[0].note)
        assertEquals("kg", p[1].unit)
        assertEquals(1.5, p[1].quantity, 0.0)
    }

    @Test fun readsPlainPastedList() {
        val p = QuickAdd.parseShared("- milk\n- 2 eggs\n- bread - wholegrain", emptyList())
        assertEquals(listOf("Milk", "Eggs", "Bread"), p.map { it.name })
        assertEquals("wholegrain", p[2].note)
        assertEquals(listOf("Milk", "Eggs"), QuickAdd.parseShared("milk, eggs", emptyList()).map { it.name })
    }
}
