import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sweep" [i.constant "Tallowmere Hall Custodian", i.constant "the marble steps"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"object-presence-train-fd2d5977c10ccfbcc11bae90\",\"start_char\":0}"
end LegalCalendar.Candidate0003
