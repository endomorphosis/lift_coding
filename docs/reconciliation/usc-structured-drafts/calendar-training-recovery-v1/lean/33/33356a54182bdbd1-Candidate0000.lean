import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "The Birch Directorate", i.constant "the dated receipts."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"coordinate-rehearsal-93a5f2c436ee39dd5de6\",\"start_char\":0}"
end LegalCalendar.Candidate0000
