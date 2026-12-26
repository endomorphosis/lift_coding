import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pull" [i.constant "Jorvane Shipping Examiner", i.constant "the blue waybills"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"ranktrain-norm-a539293942cc0c0e2d4b3e00\",\"start_char\":0}"
end LegalCalendar.Candidate0007
