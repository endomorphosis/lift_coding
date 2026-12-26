import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0015
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 756477 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "registry_frozen" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":127,\"source_id\":\"kernel-holdout/0017-15\",\"start_char\":0}"
end LegalCalendar.Candidate0015
