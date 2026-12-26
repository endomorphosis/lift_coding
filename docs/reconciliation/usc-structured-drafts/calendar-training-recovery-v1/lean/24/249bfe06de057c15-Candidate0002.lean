import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the record is complete"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "consult Weska" [i.constant "Hobrel Weighing Delegate", i.constant "Harbor Reviewer"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":97,\"source_id\":\"reranker-norm-9843623baa0f1188b9c9dc69\",\"start_char\":0}"
end LegalCalendar.Candidate0002
