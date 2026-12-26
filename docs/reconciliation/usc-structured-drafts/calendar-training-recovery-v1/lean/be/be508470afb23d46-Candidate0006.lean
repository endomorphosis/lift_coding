import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold" [i.constant "Orvelle Treasury Desk", i.constant "back the sample vouchers"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"contrast-norm-c18965487a1f1f88887484e3\",\"start_char\":0}"
end LegalCalendar.Candidate0006
