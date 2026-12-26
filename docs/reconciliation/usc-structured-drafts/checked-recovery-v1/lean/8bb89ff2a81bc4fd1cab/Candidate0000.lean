import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"flat-countermodel:obligation\",\"start_char\":0}"
end LegalCalendar.Candidate0000
