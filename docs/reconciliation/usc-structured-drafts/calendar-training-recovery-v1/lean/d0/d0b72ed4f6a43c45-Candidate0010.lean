import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0010
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 785483 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "mailing_cleared" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 8 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":131,\"source_id\":\"role-reward-eval/0046-prediction-34\",\"start_char\":0}"
end LegalCalendar.Candidate0010
