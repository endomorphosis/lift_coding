import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "archivist"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":39,\"source_id\":\"flat:instant\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "Élan Office", i.constant "records"] t))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":39,\"source_id\":\"flat:instant\",\"start_char\":0}"
end LegalCalendar.Candidate0000
