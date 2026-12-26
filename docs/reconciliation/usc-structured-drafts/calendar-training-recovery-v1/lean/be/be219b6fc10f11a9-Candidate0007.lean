import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "register" [i.constant "Westralin Trestle Agent", i.constant "the inlet sketch"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"conditioned-rank-test-60df3b2b8b6a5259c6e4974b\",\"start_char\":0}"
end LegalCalendar.Candidate0007
