import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ (fun t => i.atom "retain" [i.constant "A", i.constant "records"] t) u))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":41,\"source_id\":\"shorter-role\",\"start_char\":0}"
end LegalCalendar.Candidate0001
