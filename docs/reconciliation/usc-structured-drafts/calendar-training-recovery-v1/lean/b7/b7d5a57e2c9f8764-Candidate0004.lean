import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 800306 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "quay_slot_reserved" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "dispatch by courier" [i.constant "harbor certification office", i.constant "cargo permit"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":175,\"source_id\":\"phrase-action-eval/0037-action-model-16\",\"start_char\":0}"
end LegalCalendar.Candidate0004
