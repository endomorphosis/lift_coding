import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "Veyri Ledger Clerk", i.constant "Caldra Registry Auditor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"reranker-norm-334d0592cd1746dbfb3769df\",\"start_char\":0}"
end LegalCalendar.Candidate0005
