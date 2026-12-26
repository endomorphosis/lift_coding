import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "meet Soryn" [i.constant "Luesa Cabinet", i.constant "Gallery Keeper"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":63,\"source_id\":\"reranker-norm-9cd4bb23f2da2ce4e7e2cd9d\",\"start_char\":0}"
end LegalCalendar.Candidate0006
