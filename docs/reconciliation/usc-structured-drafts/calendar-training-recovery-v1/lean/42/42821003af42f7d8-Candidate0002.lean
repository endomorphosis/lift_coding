import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 873401 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "fletching remains dry" [] t) t) ∧ (¬ (((fun t => i.atom "tensile tests show tears" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "feather_packet_tested" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "imprint countermark" [i.constant "fletchkeeper", i.constant "basalt arrow case"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":245,\"source_id\":\"qualfresh-basalt-both-modality-2\",\"start_char\":0}"
end LegalCalendar.Candidate0002
