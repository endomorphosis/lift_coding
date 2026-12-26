import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "The Supply Inspector", i.constant "shipment seals"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":48,\"source_id\":\"natural-a2de42be6ac9cfe2\",\"start_char\":0}"
end LegalCalendar.Candidate0001
