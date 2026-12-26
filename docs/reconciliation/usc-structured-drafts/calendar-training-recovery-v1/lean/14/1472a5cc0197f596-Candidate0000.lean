import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify Werrath Receipt" [i.constant "Valhend Finance Examiner", i.constant "Officer"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"ranktrain-norm-e037ed4514004d17fcb0e668\",\"start_char\":0}"
end LegalCalendar.Candidate0000
