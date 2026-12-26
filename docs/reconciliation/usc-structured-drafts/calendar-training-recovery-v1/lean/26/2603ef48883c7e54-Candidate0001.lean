import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pull" [i.constant "Othrel Meter Trustee", i.constant "the blue cards"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"reranker-norm-6aadf009a839cd7057578420\",\"start_char\":0}"
end LegalCalendar.Candidate0001
