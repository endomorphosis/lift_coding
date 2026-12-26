import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "Penwick", i.constant "the penwick register number 133"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"grounding-train-5da1e9c603486b7eb65a\",\"start_char\":0}"
end LegalCalendar.Candidate0005
