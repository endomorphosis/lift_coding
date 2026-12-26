import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "appeal" [i.constant "Urvellan Glass Clerk", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":32,\"source_id\":\"conditioned-rank-test-288deb662aace6c75ef26008\",\"start_char\":0}"
end LegalCalendar.Candidate0006
