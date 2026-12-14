import BavaKama.Avot
import BavaKama.Shor
import BavaKama.KalVachomer
import BavaKama.BorVeEsh
import BavaKama.Geneivah
import BavaKama.Chovel
import BavaKama.Contradictions
import BavaKama.Arguments
import BavaKama.Refs.Faults
import BavaKama.Refs.Text
import BavaKama.Shas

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
#print axioms KalVachomer.tarfon_needs_his_reading
#print axioms KalVachomer.sages_answer_needs_K
#print axioms KalVachomer.tarfon_either_reading
#print axioms KalVachomer.matches_shor_table
#print axioms Bor.less_than_ten
#print axioms Bor.shor_velo_adam_chamor_velo_kelim
#print axioms Esh.sender_never_pays_in_court
#print axioms Geneivah.merubah_midat_tashlumei_kefel
#print axioms Geneivah.modeh_bikenas_patur
#print axioms Chovel.hachovel_bahen_chayav
#print axioms Chovel.adam_muad_leolam

-- Contradictions: each literal clash, and each resolution's consistency
#print axioms Contradictions.Safek.literal_contradiction
#print axioms Contradictions.Safek.resolved_consistent
#print axioms Contradictions.ShorHamazik.literal_contradiction
#print axioms Contradictions.ShorHamazik.shmuel_consistent
#print axioms Contradictions.Counts.chamishah_muadin_names_eleven
#print axioms Contradictions.MahBein.clash_with_kofer
#print axioms Contradictions.MahBein.clash_with_gentile
#print axioms Contradictions.MahBein.resolved_consistent
#print axioms Contradictions.Meitav.literal_contradiction
#print axioms Contradictions.Meitav.resolved_consistent
#print axioms Contradictions.BechalMakom.literal_contradiction
#print axioms Contradictions.BechalMakom.resolved_consistent
#print axioms Contradictions.AdamMuad.clash
#print axioms Contradictions.AdamMuad.resolved_consistent
#print axioms Contradictions.KoferBabor.literal_contradiction
#print axioms Contradictions.KoferBabor.resolved_consistent
#print axioms Contradictions.Apotropos.literal_contradiction
#print axioms Contradictions.Apotropos.resolved_consistent
#print axioms Contradictions.RakNezek.literal_contradiction
#print axioms Contradictions.RakNezek.resolved_consistent
#print axioms Contradictions.KeshaatHagezelah.clash_9_2
#print axioms Contradictions.KeshaatHagezelah.clash_10_5
#print axioms Contradictions.KeshaatHagezelah.resolved_consistent
#print axioms Contradictions.EvedKenaani.literal_contradiction
#print axioms Contradictions.EvedKenaani.resolved_consistent
#print axioms Contradictions.Reiehu.mimah_nafshach
#print axioms Contradictions.Shemirah.literal_breaks_order
#print axioms Contradictions.Shemirah.ravAdda_consistent

-- Arguments
#print axioms Arguments.Mutar.gap
#print axioms Arguments.Mutar.agree_same_rate
#print axioms Arguments.Mutar.payer_reverses
#print axioms Arguments.NagachArbaah.third
#print axioms Arguments.NagachArbaah.rabbiMeir_not_creditors
#print axioms Arguments.DemeiVeladot.reductio
#print axioms Arguments.ChomeshAlChomesh.ends
#print axioms Arguments.TashlumeiShloshah.shloshah_only_for_ox
#print axioms Arguments.KimLei.pays_iff_not_capital
#print axioms Arguments.Baalut.four_or_five_iff_still_victims
#print axioms Arguments.Holech.mustGo_iff_perutah_of_principal

-- Verse-reference audit (LEXIFINA.md)
#print axioms Refs.book_count
#print axioms Refs.chapter_count
#print axioms Refs.verse_count
#print axioms Refs.cite_count
#print axioms Refs.cites_by_perek
#print axioms Refs.prose_count
#print axioms Refs.all_parsed
#print axioms Refs.perek1_ok
#print axioms Refs.perek2_ok
#print axioms Refs.perek3_ok
#print axioms Refs.perek4_ok
#print axioms Refs.perek5_ok
#print axioms Refs.perek6_ok
#print axioms Refs.perek7_ok
#print axioms Refs.perek8_ok
#print axioms Refs.perek9_ok
#print axioms Refs.perek10_ok
#print axioms Refs.prose_ok
#print axioms Refs.faults
#print axioms Refs.none_missing
#print axioms Refs.numerals
#print axioms Refs.decalogue_exodus
#print axioms Refs.decalogue_deuteronomy
#print axioms Refs.decalogue_deuteronomy'
#print axioms Refs.misquote_87a
#print axioms Refs.outside_92b
#print axioms Refs.numeral_101b
#print axioms Refs.variant_103b
#print axioms Refs.variant_119a
#print axioms Refs.Text.order_3_7
#print axioms Refs.Text.figure_4_5

-- All of Shas (SHAS.md)
#print axioms BavaKama.Shas.bavli_amudim
#print axioms BavaKama.Shas.mishnayot
#print axioms BavaKama.Shas.MishnahVerses1.statuses
#print axioms BavaKama.Shas.MishnahVerses1.faults_eq
#print axioms BavaKama.Shas.BavliVerses1.statuses
#print axioms BavaKama.Shas.BavliVerses1.faults_eq
#print axioms BavaKama.Shas.BavliVerses2.statuses
#print axioms BavaKama.Shas.BavliVerses2.faults_eq
#print axioms BavaKama.Shas.BavliVerses3.statuses
#print axioms BavaKama.Shas.BavliVerses3.faults_eq
#print axioms BavaKama.Shas.BavliVerses4.statuses
#print axioms BavaKama.Shas.BavliVerses4.faults_eq
#print axioms BavaKama.Shas.BavliVerses5.statuses
#print axioms BavaKama.Shas.BavliVerses5.faults_eq
#print axioms BavaKama.Shas.BavliVerses6.statuses
#print axioms BavaKama.Shas.BavliVerses6.faults_eq
#print axioms BavaKama.Shas.BavliVerses7.statuses
#print axioms BavaKama.Shas.BavliVerses7.faults_eq
#print axioms BavaKama.Shas.BavliVerses8.statuses
#print axioms BavaKama.Shas.BavliVerses8.faults_eq
#print axioms BavaKama.Shas.BavliVerses9.statuses
#print axioms BavaKama.Shas.BavliVerses9.faults_eq
#print axioms BavaKama.Shas.BavliVerses10.statuses
#print axioms BavaKama.Shas.BavliVerses10.faults_eq
#print axioms BavaKama.Shas.BavliVerses11.statuses
#print axioms BavaKama.Shas.BavliVerses11.faults_eq
#print axioms BavaKama.Shas.BavliVerses12.statuses
#print axioms BavaKama.Shas.BavliVerses12.faults_eq
#print axioms BavaKama.Shas.RashiVerses1.statuses
#print axioms BavaKama.Shas.RashiVerses1.faults_eq
#print axioms BavaKama.Shas.RashiVerses2.statuses
#print axioms BavaKama.Shas.RashiVerses2.faults_eq
#print axioms BavaKama.Shas.RashiVerses3.statuses
#print axioms BavaKama.Shas.RashiVerses3.faults_eq
#print axioms BavaKama.Shas.TosafotVerses1.statuses
#print axioms BavaKama.Shas.TosafotVerses1.faults_eq
#print axioms BavaKama.Shas.BartenuraVerses1.statuses
#print axioms BavaKama.Shas.BartenuraVerses1.faults_eq
#print axioms BavaKama.Shas.BartenuraVerses2.statuses
#print axioms BavaKama.Shas.BartenuraVerses2.faults_eq
#print axioms BavaKama.Shas.YerushalmiVerses1.statuses
#print axioms BavaKama.Shas.YerushalmiVerses1.faults_eq
#print axioms BavaKama.Shas.YerushalmiVerses2.statuses
#print axioms BavaKama.Shas.YerushalmiVerses2.faults_eq
#print axioms BavaKama.Shas.RashiPages1.statuses
#print axioms BavaKama.Shas.RashiPages1.faults_eq
#print axioms BavaKama.Shas.RashiPages2.statuses
#print axioms BavaKama.Shas.RashiPages2.faults_eq
#print axioms BavaKama.Shas.RashiPages3.statuses
#print axioms BavaKama.Shas.RashiPages3.faults_eq
#print axioms BavaKama.Shas.TosafotPages1.statuses
#print axioms BavaKama.Shas.TosafotPages1.faults_eq
#print axioms BavaKama.Shas.TosafotPages2.statuses
#print axioms BavaKama.Shas.TosafotPages2.faults_eq
#print axioms BavaKama.Shas.TosafotPages3.statuses
#print axioms BavaKama.Shas.TosafotPages3.faults_eq
#print axioms BavaKama.Shas.TosafotPages4.statuses
#print axioms BavaKama.Shas.TosafotPages4.faults_eq
#print axioms BavaKama.Shas.TosafotPages5.statuses
#print axioms BavaKama.Shas.TosafotPages5.faults_eq
#print axioms BavaKama.Shas.TosafotPages6.statuses
#print axioms BavaKama.Shas.TosafotPages6.faults_eq
#print axioms BavaKama.Shas.TosafotPages7.statuses
#print axioms BavaKama.Shas.TosafotPages7.faults_eq
#print axioms BavaKama.Shas.TosafotPages8.statuses
#print axioms BavaKama.Shas.TosafotPages8.faults_eq
#print axioms BavaKama.Shas.BartenuraPages1.statuses
#print axioms BavaKama.Shas.BartenuraPages1.faults_eq
#print axioms BavaKama.Shas.MishnahRefs.statuses
#print axioms BavaKama.Shas.MishnahRefs.faults_eq
