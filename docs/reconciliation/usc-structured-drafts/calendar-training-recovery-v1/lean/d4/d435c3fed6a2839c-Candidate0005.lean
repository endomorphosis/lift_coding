import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 873401 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "feather_packet_tested" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "imprint countermark" [i.constant "fletchkeeper", i.constant "basalt arrow case"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":168,\"source_id\":\"qualfresh-basalt-neither-modality-5\",\"start_char\":0}"
end LegalCalendar.Candidate0005
