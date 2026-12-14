package com.mutty.shoppinglist

/** Built-in guesses for which aisle an item belongs to. Learned choices (history) always win. */
object Categorizer {
    const val PRODUCE = "Produce"
    const val BAKERY = "Bakery"
    const val DAIRY = "Dairy & eggs"
    const val MEAT = "Meat & fish"
    const val FROZEN = "Frozen"
    const val PANTRY = "Pantry"
    const val SNACKS = "Snacks & sweets"
    const val DRINKS = "Drinks"
    const val HOUSEHOLD = "Household"
    const val PERSONAL = "Personal care"
    const val BABY_PET = "Baby & pet"
    const val OTHER = "Other"

    val DEFAULT_ORDER = listOf(PRODUCE, BAKERY, DAIRY, MEAT, FROZEN, PANTRY, SNACKS, DRINKS, HOUSEHOLD, PERSONAL, BABY_PET, OTHER)

    private val words: Map<String, String> = buildMap {
        fun add(cat: String, vararg w: String) = w.forEach { put(it, cat) }
        add(PRODUCE, "apple", "apples", "banana", "bananas", "orange", "oranges", "lemon", "lemons", "lime", "limes",
            "grape", "grapes", "strawberries", "strawberry", "blueberries", "raspberries", "berries", "melon", "watermelon",
            "pear", "pears", "peach", "peaches", "plum", "plums", "mango", "mangos", "pineapple", "kiwi", "avocado", "avocados",
            "tomato", "tomatoes", "potato", "potatoes", "onion", "onions", "garlic", "ginger", "carrot", "carrots",
            "lettuce", "salad", "spinach", "kale", "cabbage", "broccoli", "cauliflower", "cucumber", "cucumbers", "pepper",
            "peppers", "zucchini", "courgette", "mushroom", "mushrooms", "celery", "corn", "beans", "peas", "herbs",
            "parsley", "cilantro", "coriander", "basil", "mint", "leek", "leeks", "squash", "pumpkin", "radish", "beet",
            "beets", "asparagus", "eggplant", "aubergine", "fruit", "vegetables", "veggies", "cherries", "scallions", "shallots",
            "sweet potato", "sweet potatoes", "grapefruit", "nectarines", "apricots", "dates", "figs", "jalapeno", "chili", "chilies")
        add(BAKERY, "bread", "bagel", "bagels", "baguette", "buns", "bun", "rolls", "croissant", "croissants", "muffin",
            "muffins", "tortilla", "tortillas", "pita", "naan", "cake", "donuts", "doughnuts", "pastry", "pastries", "loaf",
            "sourdough", "brioche", "wraps", "english muffins", "pie")
        add(DAIRY, "milk", "eggs", "egg", "butter", "cheese", "yogurt", "yoghurt", "cream", "sour cream", "cottage cheese",
            "cream cheese", "mozzarella", "cheddar", "parmesan", "feta", "margarine", "kefir", "half and half", "creamer",
            "oat milk", "almond milk", "soy milk", "whipped cream", "ricotta", "brie", "ghee", "custard")
        add(MEAT, "chicken", "beef", "pork", "lamb", "turkey", "ham", "bacon", "sausage", "sausages", "steak", "mince",
            "ground beef", "salmon", "tuna steak", "fish", "shrimp", "prawns", "cod", "tilapia", "salami", "pepperoni",
            "hot dogs", "meatballs", "ribs", "chicken breast", "chicken thighs", "wings", "deli meat", "crab", "lobster",
            "mussels", "trout", "tofu", "tempeh")
        add(FROZEN, "ice cream", "frozen", "frozen pizza", "pizza", "fries", "frozen peas", "ice", "popsicles",
            "frozen vegetables", "frozen fruit", "waffles", "fish sticks", "nuggets", "gelato", "sorbet")
        add(PANTRY, "rice", "pasta", "spaghetti", "noodles", "flour", "sugar", "salt", "oil", "olive oil", "vinegar",
            "cereal", "oats", "oatmeal", "granola", "honey", "jam", "peanut butter", "nutella", "ketchup", "mustard", "mayo",
            "mayonnaise", "sauce", "pasta sauce", "salsa", "soup", "stock", "broth", "canned tomatoes", "tuna", "beans can",
            "lentils", "chickpeas", "spices", "cinnamon", "paprika", "baking soda", "baking powder", "yeast", "vanilla",
            "soy sauce", "hot sauce", "syrup", "maple syrup", "coffee", "tea", "cocoa", "quinoa", "couscous", "breadcrumbs",
            "crackers", "nuts", "almonds", "walnuts", "raisins", "dressing", "pickles", "olives", "coconut milk", "bouillon",
            "cornstarch", "sardines", "tomato paste", "curry", "seasoning", "pepper flakes", "black pepper")
        add(SNACKS, "chips", "crisps", "cookies", "biscuits", "chocolate", "candy", "sweets", "popcorn", "pretzels",
            "gum", "snacks", "granola bars", "bars", "dip", "trail mix", "marshmallows", "gummies", "jerky")
        add(DRINKS, "water", "sparkling water", "juice", "orange juice", "soda", "coke", "pepsi", "sprite", "beer", "wine",
            "lemonade", "energy drink", "energy drinks", "kombucha", "seltzer", "iced tea", "cider", "vodka", "whiskey",
            "rum", "gin", "tonic", "sports drink", "gatorade")
        add(HOUSEHOLD, "paper towels", "toilet paper", "tissues", "napkins", "trash bags", "bin bags", "garbage bags",
            "detergent", "laundry detergent", "dish soap", "dishwasher tablets", "sponges", "sponge", "foil", "aluminum foil",
            "plastic wrap", "cling film", "zip bags", "ziploc", "bleach", "cleaner", "batteries", "light bulbs", "bulbs",
            "candles", "matches", "fabric softener", "softener", "air freshener", "wipes", "cleaning wipes", "baking paper",
            "parchment paper", "lighter", "charcoal", "glass cleaner", "mop", "broom", "gloves")
        add(PERSONAL, "shampoo", "conditioner", "soap", "body wash", "toothpaste", "toothbrush", "floss", "mouthwash",
            "deodorant", "razor", "razors", "shaving cream", "lotion", "sunscreen", "tampons", "pads", "cotton", "q-tips",
            "makeup", "vitamins", "medicine", "painkillers", "ibuprofen", "paracetamol", "tylenol", "band-aids", "plasters",
            "hand soap", "lip balm", "contact solution", "hair gel", "moisturizer")
        add(BABY_PET, "diapers", "nappies", "baby wipes", "formula", "baby food", "dog food", "cat food", "cat litter",
            "litter", "pet food", "dog treats", "cat treats", "bird seed", "fish food")
    }

    fun guess(name: String): String {
        val n = name.lowercase().trim()
        if (n.isEmpty()) return ""
        words[n]?.let { return it }
        // Try singular / plural forms.
        words[n.removeSuffix("s")]?.let { return it }
        words[n + "s"]?.let { return it }
        // Longest matching multi-word phrase inside the name, then last word ("greek yogurt" -> yogurt).
        val hit = words.keys.filter { it.contains(' ') && n.contains(it) }.maxByOrNull { it.length }
        if (hit != null) return words.getValue(hit)
        val tokens = n.split(Regex("[^a-z]+")).filter { it.isNotEmpty() }
        for (t in tokens.reversed()) {
            words[t]?.let { return it }
            words[t.removeSuffix("s")]?.let { return it }
        }
        return ""
    }
}
