import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "brief" [i.constant "Lomedin Gate Reporter", i.constant "Kavrel Panel Custodian"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"source-cue-363ea23b25a7fb63a42962fe\",\"start_char\":0}"
end LegalCalendar.Candidate0004
