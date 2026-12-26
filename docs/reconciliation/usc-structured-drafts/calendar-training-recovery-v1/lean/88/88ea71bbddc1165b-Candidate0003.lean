import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "mark" [i.constant "Mervan Intake Keeper", i.constant "the brass counter estimates"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"reranker-norm-471fbd3d94a3189f0faec366\",\"start_char\":0}"
end LegalCalendar.Candidate0003
