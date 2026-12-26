import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "mark down" [i.constant "Mervan Intake Keeper", i.constant "the brass counter estimates"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"reranker-norm-e224985610ebc04a2f5915b5\",\"start_char\":0}"
end LegalCalendar.Candidate0001
