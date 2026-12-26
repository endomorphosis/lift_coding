import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "The Supply Inspector", i.constant "shipment seals"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":49,\"source_id\":\"natural-65d97398b77776fc\",\"start_char\":0}"
end LegalCalendar.Candidate0003
