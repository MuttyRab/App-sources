import BavaKama.Avot
import BavaKama.Shor
import BavaKama.KalVachomer
import BavaKama.BorVeEsh
import BavaKama.Geneivah
import BavaKama.Chovel

/-!
# Audit

Prints the axioms each main theorem depends on. A proof with a gap would list `sorryAx`;
one that trusted compiled code instead of the kernel would list `Lean.ofReduceBool`.
Expect only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`) or none.
-/

open BavaKama

#print axioms Avot.derivable_iff_dialectic
#print axioms Avot.lo_harei_hashor_keharei_hamaveh
#print axioms Avot.esh_not_from_shor_and_maveh
#print axioms Avot.bor_not_from_any_of_them
#print axioms Avot.hatzad_hashaveh
#print axioms Avot.toldah_of_hatzad_hashaveh
#print axioms Avot.avno_from_bor_and_esh
#print axioms Shor.measure_mono_status
#print axioms Shor.measure_mono_domain
#print axioms Shor.tam_pays_half_from_body
#print axioms Shor.muad_pays_full
#print axioms Shor.mishnah_3_9_maneh
#print axioms Shor.mishnah_3_9_chamishim
#print axioms Shor.sell_and_divide_iff_equal_value
#print axioms Shor.muad_rabbiYehuda_imp_rabbiMeir
#print axioms Shor.chayah_dispute
#print axioms KalVachomer.Argument.chachamim_le_rabbiTarfon
#print axioms KalVachomer.Argument.dispute_only_where_dayo_defeats
#print axioms KalVachomer.keren_chachamim
#print axioms KalVachomer.keren_rabbiTarfon
#print axioms KalVachomer.miriam_seven_days
#print axioms KalVachomer.matches_shor_table
#print axioms Bor.less_than_ten
#print axioms Bor.shor_velo_adam_chamor_velo_kelim
#print axioms Esh.sender_never_pays_in_court
#print axioms Geneivah.merubah_midat_tashlumei_kefel
#print axioms Geneivah.modeh_bikenas_patur
#print axioms Chovel.hachovel_bahen_chayav
#print axioms Chovel.adam_muad_leolam
