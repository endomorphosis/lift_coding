import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "The Provincial Custodian", i.constant "inspection summaries"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":63,\"source_id\":\"coordinate-rehearsal-4c8411cba99a03d8e014\",\"start_char\":0}"
end LegalCalendar.Candidate0003
