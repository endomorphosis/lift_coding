import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "measure frost" [i.constant "Dovren Ice Steward", i.constant "vial"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"source-cue-efd1a3f87de14d053a929c39\",\"start_char\":0}"
end LegalCalendar.Candidate0000
