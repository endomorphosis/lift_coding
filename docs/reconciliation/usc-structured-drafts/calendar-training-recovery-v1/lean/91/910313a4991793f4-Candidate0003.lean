import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sign" [i.constant "Edriche Bell Porter", i.constant "for ceramic tally"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":48,\"source_id\":\"source-cue-3023ed059f14ce061fc8d140\",\"start_char\":0}"
end LegalCalendar.Candidate0003
