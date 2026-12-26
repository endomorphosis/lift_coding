import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold back" [i.constant "Orvelle Treasury Desk", i.constant "the sample vouchers"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"contrast-norm-c18965487a1f1f88887484e3\",\"start_char\":0}"
end LegalCalendar.Candidate0001
