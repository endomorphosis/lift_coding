import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "stamp" [i.constant "The Driftglass Keeper", i.constant "the mica register"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"flat-eval-8a0b878797503a2b96422281\",\"start_char\":0}"
end LegalCalendar.Candidate0005
