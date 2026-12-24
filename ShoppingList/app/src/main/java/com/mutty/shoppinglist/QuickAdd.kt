package com.mutty.shoppinglist

/**
 * Turns what the person typed into one or more items.
 *  "milk"               -> milk ×1
 *  "2 milk" / "2x milk" -> milk ×2
 *  "milk x2" / "milk 2" -> milk ×2
 *  "1.5 kg flour"       -> flour 1.5 kg
 *  "milk, eggs; bread"  -> three items (also one per line)
 */
object QuickAdd {
    data class Parsed(val name: String, val quantity: Double, val unit: String, val explicitQty: Boolean, val note: String = "")

    val UNITS: List<String> = listOf(
        "kg", "g", "mg", "lb", "lbs", "oz", "l", "ml", "cl", "dl", "gal", "qt", "pt", "cup", "cups",
        "pack", "packs", "pk", "can", "cans", "bottle", "bottles", "box", "boxes", "bag", "bags",
        "jar", "jars", "dozen", "doz", "bunch", "bunches", "loaf", "loaves", "pc", "pcs", "piece", "pieces",
        "roll", "rolls", "carton", "cartons", "tin", "tins", "tub", "tubs", "head", "heads",
    )
    private val unitSet = UNITS.toSet()

    private val leading = Regex("""^(\d+(?:[.,]\d+)?|\d+/\d+)\s*[x×*]?\s+(.+)$""", RegexOption.IGNORE_CASE)
    private val leadingGlued = Regex("""^(\d+(?:[.,]\d+)?)\s*[x×*]\s*(.+)$""", RegexOption.IGNORE_CASE)
    private val trailingX = Regex("""^(.+?)\s*[x×*]\s*(\d+(?:[.,]\d+)?)$""", RegexOption.IGNORE_CASE)
    private val trailingNum = Regex("""^(.+?)\s+(\d+(?:[.,]\d+)?)$""")

    fun split(text: String): List<String> =
        text.split('\n', ',', ';')
            .map { cleanLine(it) }
            .filter { it.isNotEmpty() }

    /** Strips bullets and checkbox marks from pasted lists ("- milk", "☐ eggs", "[x] bread", "3. rice"). */
    fun cleanLine(raw: String): String {
        var s = raw.trim()
        // Bullets, checkboxes, and "3." / "3)" numbering (but not "1.5 kg").
        s = s.replace(Regex("""^(\[[ xX✓]?]|[-*•·☐☑✓✔◻▢]|\d+[.)](?=\s))\s*"""), "")
        return s.trim()
    }

    fun parseAll(text: String): List<Parsed> = split(text).mapNotNull { parseOne(it) }

    /**
     * Reads a pasted or shared list, including lists shared from this app:
     * skips the title line, aisle headings and items already bought, and keeps "(×2)" quantities and "- notes".
     * Multi-line text is split by line only, so commas inside notes survive.
     */
    fun parseShared(text: String, headings: Collection<String>): List<Parsed> {
        val lines = text.replace("\r", "").split('\n')
        if (lines.count { it.isNotBlank() } <= 1) return parseAll(text)
        val skip = headings.map { it.lowercase() }.toSet() + setOf("in cart", "other")
        val out = ArrayList<Parsed>()
        val firstIdx = lines.indexOfFirst { it.isNotBlank() }
        lines.forEachIndexed { i, raw ->
            val line = raw.trim()
            if (line.isEmpty()) return@forEachIndexed
            if (line.startsWith("✓") || line.startsWith("[x]", true) || line.startsWith("☑") || line.startsWith("✔")) return@forEachIndexed
            val bulleted = cleanLine(line) != line
            // A first line followed by a blank line is a title, like "Groceries".
            if (i == firstIdx && !bulleted && lines.getOrNull(i + 1)?.isBlank() == true) return@forEachIndexed
            if (!bulleted && line.lowercase() in skip) return@forEachIndexed
            val body = cleanLine(line)
            val m = Regex("""^(.+?) \(([^)]+)\)(?: - (.+))?$""").matchEntire(body)
            if (m != null) {
                val name = m.groupValues[1].trim()
                val q = parseOne("${m.groupValues[2].removePrefix("×").trim()} $name")
                if (q != null) { out += q.copy(note = m.groupValues[3].trim()); return@forEachIndexed }
            }
            val noteSplit = body.split(" - ", limit = 2)
            parseOne(noteSplit[0])?.let { out += it.copy(note = noteSplit.getOrNull(1)?.trim().orEmpty()) }
        }
        return out
    }

    fun parseOne(input: String): Parsed? {
        val s = cleanLine(input).replace(Regex("\\s+"), " ")
        if (s.isEmpty()) return null

        leading.matchEntire(s)?.let { m ->
            val qty = num(m.groupValues[1]) ?: return@let
            var rest = m.groupValues[2].trim()
            var unit = ""
            val firstWord = rest.substringBefore(' ').lowercase().trimEnd('.')
            if (rest.contains(' ') && firstWord in unitSet) {
                unit = firstWord
                rest = rest.substringAfter(' ').trim()
                if (rest.startsWith("of ", ignoreCase = true)) rest = rest.substring(3).trim()
            }
            if (rest.isNotEmpty() && qty > 0) return Parsed(cap(rest), qty, unit, true)
        }
        leadingGlued.matchEntire(s)?.let { m ->
            val qty = num(m.groupValues[1]) ?: return@let
            val rest = m.groupValues[2].trim()
            if (rest.isNotEmpty() && qty > 0 && rest.first().isLetter()) return Parsed(cap(rest), qty, "", true)
        }
        // "1.5kg flour"
        Regex("""^(\d+(?:[.,]\d+)?)([a-zA-Z]+)\s+(.+)$""").matchEntire(s)?.let { m ->
            val u = m.groupValues[2].lowercase()
            val qty = num(m.groupValues[1])
            if (u in unitSet && qty != null && qty > 0) return Parsed(cap(m.groupValues[3].trim()), qty, u, true)
        }
        trailingX.matchEntire(s)?.let { m ->
            val qty = num(m.groupValues[2]) ?: return@let
            if (qty > 0) return Parsed(cap(m.groupValues[1].trim()), qty, "", true)
        }
        trailingNum.matchEntire(s)?.let { m ->
            val qty = num(m.groupValues[2]) ?: return@let
            // "AA batteries 4" yes; but keep "7 up" / "Route 66" style names when the number is huge
            if (qty in 1.0..99.0) return Parsed(cap(m.groupValues[1].trim()), qty, "", true)
        }
        return Parsed(cap(s), 1.0, "", false)
    }

    private fun num(s: String): Double? {
        if (s.contains('/')) {
            val (a, b) = s.split('/')
            val d = b.toDoubleOrNull() ?: return null
            if (d == 0.0) return null
            return (a.toDoubleOrNull() ?: return null) / d
        }
        return s.replace(',', '.').toDoubleOrNull()
    }

    private fun cap(s: String): String = s.replaceFirstChar { if (it.isLowerCase()) it.titlecase() else it.toString() }
}
