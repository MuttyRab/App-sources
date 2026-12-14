import BavaKama.Refs.Check

/-!
# Checking every reference in Shas

The same tests as `BavaKama.Refs` (a cited verse exists and holds the quoted words), extended
to the whole Mishnah, Bavli, Rashi, Tosafot and Bartenura, and to the two other kinds of
reference the commentators print: a Bavli page (`(שבת דף לה.)`) and a Mishnah
(`(פ"ג מ"ו)`). Each data file carries a table of the verses its citations point to, and each
citation carries the index of its verse in that table, so a check never searches.

What each status means:
* `pass`: the cited verse exists and holds the quoted words, two or more in a row.
* `passOne`: it holds the one quoted word (a weaker pass: the next word is the Gemara's own).
* `numbering`: the words are not in the cited verse but are in another verse of the same chapter
  of the Decalogue, where editions number the verses differently.
* `miss`: no two words in a row from the twelve around the citation occur in the cited verse.
* `noSuchChapter`, `noSuchVerse`: the cited chapter or verse is not in the book.
-/

namespace BavaKama.Shas
open BavaKama.Refs

inductive VStatus
  | pass | passOne | numbering | miss | noSuchChapter | noSuchVerse | badIndex
deriving DecidableEq, Repr

/-- A verse citation. `vi` and `alt` index the file's verse table; `quote` holds the words
found in the verse (`k` of them), `near` the words around a citation that failed. -/
structure VCite where
  id : String
  ref : VRef
  vi : Nat
  quote : List String
  k : Nat
  near : List String
  alt : Option Nat

/-- Some two consecutive words of `ws` occur in a row in the verse. -/
def _root_.BavaKama.Refs.Verse.hasPair (v : Verse) : List String → Bool
  | a :: b :: rest => v.has [a, b] || v.hasPair (b :: rest)
  | _ => false

def _root_.BavaKama.Refs.VRef.chapterExists (r : VRef) : Bool := 1 ≤ r.ch && r.ch ≤ r.book.chapters.length

def VCite.status (vs : List Verse) (c : VCite) : VStatus :=
  if !c.ref.chapterExists then .noSuchChapter else
  if !c.ref.exists then .noSuchVerse else
  match vs[c.vi]? with
  | none => .badIndex
  | some v =>
    if v.ref != c.ref then .badIndex else
    if 2 ≤ c.k && c.quote.length == c.k && v.has c.quote then .pass else
    if c.k == 1 && c.quote.length == 1 && v.has c.quote then .passOne else
    match c.alt with
    | some a =>
      match vs[a]? with
      | some w => if w.ref.book == c.ref.book && w.ref.ch == c.ref.ch && w.has c.quote then .numbering else .badIndex
      | none => .badIndex
    | none => if c.near.isEmpty || v.hasPair c.near then .badIndex else .miss

/-! ## Bavli pages -/

/-- A tractate of the Bavli with the first and last amud that has text (amud `i` is daf
`i / 2 + 1`, side a when `i` is even). -/
structure Tractate where
  name : String
  first : Nat
  last : Nat

inductive TStatus
  | pass | noSuchPage | malformedNumeral | wrongDirection | badIndex
deriving DecidableEq, Repr

/-- A reference to a Bavli page from a comment on page `srcAmud` of tractate `src`.
`side` is `none` when only the daf is given; `later` is `some true` for לקמן, `some false`
for לעיל. -/
structure TRef where
  id : String
  src : Nat
  srcAmud : Nat
  tgt : Nat
  dafLetters : String
  daf : Nat
  side : Option Bool := none
  later : Option Bool := none

def TRef.amuds (r : TRef) : List Nat :=
  let a := 2 * (r.daf - 1)
  match r.side with
  | none => [a, a + 1]
  | some false => [a]
  | some true => [a + 1]

def TRef.status (ts : List Tractate) (r : TRef) : TStatus :=
  match ts[r.tgt]? with
  | none => .badIndex
  | some t =>
    if hebValue r.dafLetters != r.daf then .badIndex else
    if !(r.amuds.any fun i => t.first ≤ i && i ≤ t.last) then
      (if numeralOk r.dafLetters then .noSuchPage else .malformedNumeral)
    else
    match r.later with
    | some true => if r.src == r.tgt && r.amuds.getLast! < r.srcAmud then .wrongDirection else .pass
    | some false => if r.src == r.tgt && r.amuds.head! > r.srcAmud then .wrongDirection else .pass
    | none => .pass

/-! ## Mishnah references -/

/-- A tractate of the Mishnah: how many mishnayot each chapter has. -/
structure MTractate where
  name : String
  shape : List Nat

inductive MStatus
  | pass | noSuchChapter | noSuchMishnah | badIndex
deriving DecidableEq, Repr

structure MRef where
  id : String
  tgt : Nat
  ch : Nat
  m : Nat

def MRef.status (ms : List MTractate) (r : MRef) : MStatus :=
  match ms[r.tgt]? with
  | none => .badIndex
  | some t =>
    match t.shape[r.ch - 1]? with
    | none => .noSuchChapter
    | some n => if 1 ≤ r.ch && 1 ≤ r.m && r.m ≤ n then .pass else
                if r.ch == 0 then .noSuchChapter else .noSuchMishnah

end BavaKama.Shas
