import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "record", i.constant "agency"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"flat-countermodel:swapped-arguments\",\"start_char\":0}"
end LegalCalendar.Candidate0004
