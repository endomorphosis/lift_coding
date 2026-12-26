import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the record is complete"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "consult" [i.constant "Weska Harbor Reviewer", i.constant "Hobrel Weighing Delegate"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":97,\"source_id\":\"reranker-norm-72a079cbbf37dfd5212eeb55\",\"start_char\":0}"
end LegalCalendar.Candidate0000
