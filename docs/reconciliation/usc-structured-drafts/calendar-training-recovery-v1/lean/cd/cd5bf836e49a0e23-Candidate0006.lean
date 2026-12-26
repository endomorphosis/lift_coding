import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pull" [i.constant "Othrel Meter Trustee", i.constant "the blue cards"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"reranker-norm-7844ca2198ad16b8fd03cd78\",\"start_char\":0}"
end LegalCalendar.Candidate0006
