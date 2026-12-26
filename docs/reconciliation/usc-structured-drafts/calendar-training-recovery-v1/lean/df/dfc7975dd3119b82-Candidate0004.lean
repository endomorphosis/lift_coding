import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 4 ∧ (fun t => i.atom "inspect" [i.constant "The Licensing Officer", i.constant "storage manifests"] t) u))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":122,\"source_id\":\"natural-f21bfb1f2822bd55\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ (fun t => i.atom "submit" [i.constant "Claremont Desk", i.constant "status reports"] t) u))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":122,\"source_id\":\"natural-f21bfb1f2822bd55\",\"start_char\":0}"
end LegalCalendar.Candidate0004
