import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "brief" [i.constant "Kavrel Panel Custodian", i.constant "Lomedin Gate Reporter"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"source-cue-d80c863c2a35788c20298090\",\"start_char\":0}"
end LegalCalendar.Candidate0000
