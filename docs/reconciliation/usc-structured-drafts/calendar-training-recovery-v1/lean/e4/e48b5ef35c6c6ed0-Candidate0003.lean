import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "write out" [i.constant "Onvar Log Editor", i.constant "the bundle totals"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":49,\"source_id\":\"reranker-norm-ab761050a2f90e5c3ce9250a\",\"start_char\":0}"
end LegalCalendar.Candidate0003
