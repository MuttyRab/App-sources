import BavaKama.Basic

/-!
# The Mishnah against the Bavli's copy of it: two certificates

`scripts/mishnah_cmp.py` aligns the Vilna Mishnah (public domain) word by word with the Mishnah
text embedded in the Bavli and lists every difference. That is a mechanical check, not a proof,
so every hit was read (see `LEXIFINA.md`). Two hits are settled here.
-/

namespace BavaKama.Refs.Text

inductive Domain | publicDomain | privateDomain | otherPrivate
deriving DecidableEq, Repr

/-- Mishnah 3:7, "המבקע ...": where the wood was split and where the chip did damage. -/
def vilna37 : List (Domain × Domain) :=
  [(.privateDomain, .publicDomain), (.publicDomain, .privateDomain), (.privateDomain, .otherPrivate)]
def bavli37 : List (Domain × Domain) :=
  [(.publicDomain, .privateDomain), (.privateDomain, .publicDomain), (.privateDomain, .otherPrivate)]

/-- The diff flags 3:7 because the domains are swapped word for word; the two texts list the
same three cases in a different order, and all three are liable in both, so the ruling is the
same. A false alarm, closed by proof. -/
theorem order_3_7 : vilna37 ≠ bavli37 ∧ vilna37.Perm bavli37 := by decide

/-- Mishnah 4:5: an ox kills a slave; the owner gives 30 sela "whether the slave is worth a
maneh (Vilna Mishnah) / a hundred maneh (Bavli, Kaufmann) or only a dinar". The figures conflict
(100 zuz against 10,000), but the payment does not depend on the slave's worth at all, so the
illustration cannot change the ruling. -/
def slavePayment (_worthZuz : Nat) : Nat := 30 * 4   -- 30 sela, in zuz

theorem figure_4_5 : (100 : Nat) ≠ 100 * 100 ∧
    slavePayment 100 = slavePayment (100 * 100) ∧ slavePayment 100 = slavePayment 1 := by decide

end BavaKama.Refs.Text
