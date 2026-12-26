import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "not" [i.constant "Westralin Trestle Agent", i.constant "register"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":41,\"source_id\":\"conditioned-rank-test-315a692a234f7037a49b8540\",\"start_char\":0}"
end LegalCalendar.Candidate0004
