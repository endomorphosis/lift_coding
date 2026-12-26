import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "register" [i.constant "Westralin Trestle Agent", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":41,\"source_id\":\"conditioned-rank-test-315a692a234f7037a49b8540\",\"start_char\":0}"
end LegalCalendar.Candidate0007
