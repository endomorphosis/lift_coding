import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold" [i.constant "Orvelle Treasury Desk", i.constant "the sample vouchers"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"contrast-norm-d7257fb9899f1ed9631b48f9\",\"start_char\":0}"
end LegalCalendar.Candidate0005
