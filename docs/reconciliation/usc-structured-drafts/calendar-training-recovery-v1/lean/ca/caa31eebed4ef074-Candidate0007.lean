import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the signal arrives"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "call" [i.constant "Drazel Paging Office", i.constant "the temporary clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":79,\"source_id\":\"reranker-norm-863036e97e33954cc4120586\",\"start_char\":0}"
end LegalCalendar.Candidate0007
