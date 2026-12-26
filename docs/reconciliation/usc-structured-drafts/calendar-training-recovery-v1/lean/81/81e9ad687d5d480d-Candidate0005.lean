import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sweep" [i.constant "Tallowmere Hall Custodian"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":41,\"source_id\":\"object-presence-train-e5f136743a3db64d76b105de\",\"start_char\":0}"
end LegalCalendar.Candidate0005
