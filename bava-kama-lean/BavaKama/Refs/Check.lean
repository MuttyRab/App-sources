import BavaKama.Refs.Tanakh

/-!
# Verse references: what "checked" means

The Gemara rests its rulings on verses. The Wikisource edition of the Bavli prints a citation
before each verse it quotes, such as `(שמות כא, כח) כי יגח`. Those citations are this
tractate's cross-references, the counterpart of the section references Lexifina checked in
the US Code. A citation passes two tests here:

* **It exists.** The cited book is in the Tanakh, and the cited chapter and verse are within
  that book's chapter and verse counts (`VRef.exists`, against `Book.chapters`).
* **It says what is quoted.** The words printed after the citation occur, in order and next to
  each other, in the cited verse (`Verse.has`).

Spelling is compared loosely in one stated way (`normW`). Biblical Hebrew writes many words
with or without the letters ו and י, and the Talmud's copyists did not follow the verse's
spelling, so both letters are dropped before comparing. Final letter forms are folded. The
first quoted word may also carry one prefix letter more or less than the verse's word, or a
final ה more or less (`firstMatch`), because a quote begins mid-sentence, as in
`ונתת` for the verse's `ונתתה`. Every later word must match exactly at that spelling level.
-/

namespace BavaKama.Refs

/-- A verse address. -/
structure VRef where
  book : Book
  ch : Nat
  v : Nat
deriving DecidableEq, Repr

/-- The chapter and verse are within the book's counts. -/
def VRef.exists (r : VRef) : Bool :=
  match r.book.chapters[r.ch - 1]? with
  | some n => 1 ≤ r.ch && 1 ≤ r.v && r.v ≤ n
  | none => false

/-- The spelling level: ו and י dropped, final forms folded. -/
def normC (c : Char) : List Char :=
  if c = 'ו' ∨ c = 'י' then [] else
  if c = 'ך' then ['כ'] else if c = 'ם' then ['מ'] else if c = 'ן' then ['נ'] else
  if c = 'ף' then ['פ'] else if c = 'ץ' then ['צ'] else [c]

def normW (s : String) : List Char := s.toList.flatMap normC

/-- Letters that attach to the front of a Hebrew word (ו is already dropped by `normC`). -/
def prefixLetters : List Char := ['ב', 'ל', 'כ', 'מ', 'ש', 'ה', 'ד']

/-- The first quoted word `a` against a verse word `b`. -/
def firstMatch (a b : List Char) : Bool :=
  a == b
  || (match b with | c :: b' => prefixLetters.contains c && b' == a && !a.isEmpty | [] => false)
  || (match a with | c :: a' => prefixLetters.contains c && a' == b && !b.isEmpty | [] => false)
  || b == a ++ ['ה'] || a == b ++ ['ה']

def restMatch : List (List Char) → List (List Char) → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a == b && restMatch as bs

/-- The quote occurs as a contiguous run somewhere in the verse. -/
def runIn (q : List (List Char)) : List (List Char) → Bool
  | [] => q.isEmpty
  | b :: bs =>
    (match q with
     | [] => true
     | a :: as => firstMatch a b && restMatch as bs) || runIn q bs

/-- A verse's words as printed in the Tanakh (the read form, *qeri*); `ketiv` holds the
written form where the two differ. -/
structure Verse where
  ref : VRef
  words : List String
  ketiv : List String := []

def Verse.has (v : Verse) (q : List String) : Bool :=
  runIn (q.map normW) (v.words.map normW) || (!v.ketiv.isEmpty && runIn (q.map normW) (v.ketiv.map normW))

def lookup (vs : List Verse) (r : VRef) : Option Verse := vs.find? (·.ref == r)

/-! ## Hebrew numerals

A citation writes chapter and verse in Hebrew letters (`כא` = 21). `hebValue` adds the letters
up; `canonical` writes a number the standard way, largest letter first, with 15 and 16 as
`טו` and `טז`. A printed numeral is well formed when it is the canonical spelling of its value. -/

def letterValue (c : Char) : Nat :=
  match c with
  | 'א' => 1 | 'ב' => 2 | 'ג' => 3 | 'ד' => 4 | 'ה' => 5 | 'ו' => 6 | 'ז' => 7 | 'ח' => 8
  | 'ט' => 9 | 'י' => 10 | 'כ' => 20 | 'ך' => 20 | 'ל' => 30 | 'מ' => 40 | 'ם' => 40
  | 'נ' => 50 | 'ן' => 50 | 'ס' => 60 | 'ע' => 70 | 'פ' => 80 | 'ף' => 80 | 'צ' => 90
  | 'ץ' => 90 | 'ק' => 100 | 'ר' => 200 | 'ש' => 300 | 'ת' => 400 | _ => 0

def hebValue (s : String) : Nat := (s.toList.map letterValue).sum

def onesL : List Char := ['א', 'ב', 'ג', 'ד', 'ה', 'ו', 'ז', 'ח', 'ט']
def tensL : List Char := ['י', 'כ', 'ל', 'מ', 'נ', 'ס', 'ע', 'פ', 'צ']

/-- Standard spelling of 1–199 (every chapter and verse number in the Tanakh is below 200). -/
def canonical (n : Nat) : List Char :=
  let h := if n ≥ 100 then ['ק'] else []
  let r := n % 100
  if r = 15 then h ++ ['ט', 'ו'] else if r = 16 then h ++ ['ט', 'ז'] else
  h ++ (if r ≥ 10 then [tensL.getD (r / 10 - 1) ' '] else [])
    ++ (if r % 10 ≥ 1 then [onesL.getD (r % 10 - 1) ' '] else [])

def numeralOk (s : String) : Bool := s.toList == canonical (hebValue s)

/-! ## Citations and prose references -/

/-- A printed citation and the words printed after it. `k` is how many of those words the
check claims are in the verse; for a citation that fails, `k` is the words tried. -/
structure Cite where
  id : String
  perek : Nat
  bookName : String
  chH : String
  vH : String
  ref : Option VRef
  quote : List String
  k : Nat
deriving Inhabited

inductive Status
  | ok
  | noSuchVerse
  | notInVerse
  | outsideTanakh
deriving DecidableEq, Repr

def Cite.status (vs : List Verse) (c : Cite) : Status :=
  match c.ref with
  | none => .outsideTanakh
  | some r =>
    if !r.exists then .noSuchVerse else
    match lookup vs r with
    | none => .notInVerse
    | some v => if 1 ≤ c.k && v.has (c.quote.take c.k) then .ok else .notInVerse

/-- The chapter and verse the generator stored are the values of the printed letters. -/
def Cite.parsed (c : Cite) : Bool :=
  match c.ref with
  | none => true
  | some r => hebValue c.chH == r.ch && hebValue c.vH == r.v

def Cite.wellFormed (c : Cite) : Bool := numeralOk c.chH && numeralOk c.vH

/-- A verse quoted in the Gemara's own words ("דכתיב", "שנאמר", "אמר קרא" ...) with no
printed citation. The generator searched the whole Tanakh and names the verse found. -/
structure Prose where
  id : String
  perek : Nat
  formula : String
  quote : List String
  ref : VRef
  k : Nat

def Prose.ok (vs : List Verse) (p : Prose) : Bool :=
  p.ref.exists && 2 ≤ p.k &&
  match lookup vs p.ref with
  | none => false
  | some v => v.has (p.quote.take p.k)

end BavaKama.Refs
