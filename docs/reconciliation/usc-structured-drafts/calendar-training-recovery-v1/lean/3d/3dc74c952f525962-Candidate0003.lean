import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "file" [i.constant "The Board", i.constant "reports"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":27,\"source_id\":\"permission_to_obligation\",\"start_char\":0}"
end LegalCalendar.Candidate0003
