import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "write" [i.constant "Onvar Log Editor", i.constant "the bundle totals"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":45,\"source_id\":\"reranker-norm-fb3643dffc3e84bd5d18c3e8\",\"start_char\":0}"
end LegalCalendar.Candidate0007
