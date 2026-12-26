import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 774374 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "folio_assigned" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "scan" [i.constant "reviewer", i.constant "warrant"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":128,\"source_id\":\"open-vocabulary-eval/0012-readout-3\",\"start_char\":0}"
end LegalCalendar.Candidate0003
