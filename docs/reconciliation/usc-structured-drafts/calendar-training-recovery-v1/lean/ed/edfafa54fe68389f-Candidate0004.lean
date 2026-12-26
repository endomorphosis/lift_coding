import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "meet" [i.constant "Soryn Gallery Keeper", i.constant "Luesa Cabinet Warden"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":63,\"source_id\":\"reranker-norm-be3f768a00917fe1c5b90edd\",\"start_char\":0}"
end LegalCalendar.Candidate0004
