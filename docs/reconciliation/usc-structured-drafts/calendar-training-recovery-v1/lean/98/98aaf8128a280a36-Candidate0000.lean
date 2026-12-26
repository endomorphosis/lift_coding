import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify Veyri Ledger" [i.constant "Caldra Registry Auditor", i.constant "Clerk"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"reranker-norm-9eace3e2ee5491247c86dcea\",\"start_char\":0}"
end LegalCalendar.Candidate0000
