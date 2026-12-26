import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"flat-countermodel:prohibition\",\"start_char\":0}"
end LegalCalendar.Candidate0002
