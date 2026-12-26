import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ (fun t => i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] t) u))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":126,\"source_id\":\"fresh-norm-0176881c81eb6e5d\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Élan Office", i.constant "expense sheets"] t))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":126,\"source_id\":\"fresh-norm-0176881c81eb6e5d\",\"start_char\":0}"
end LegalCalendar.Candidate0000
