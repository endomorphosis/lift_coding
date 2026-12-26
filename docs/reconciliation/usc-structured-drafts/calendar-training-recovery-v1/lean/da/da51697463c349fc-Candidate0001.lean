import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 869888 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "seed_bin_numbered" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 6 ∧ (fun t => i.atom "sift twice" [i.constant "seedwright", i.constant "achene sachet"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":150,\"source_id\":\"qualfresh-achene-neither-modality-1\",\"start_char\":0}"
end LegalCalendar.Candidate0001
