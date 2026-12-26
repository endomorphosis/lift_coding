import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pull out" [i.constant "Jorvane Shipping Examiner", i.constant "the blue waybills"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"ranktrain-norm-32b00a951911ab0feb85e638\",\"start_char\":0}"
end LegalCalendar.Candidate0003
