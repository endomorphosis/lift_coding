import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "set" [i.constant "Jorven Lantern Surveyor", i.constant "the tallow counter"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"conditioned-rank-test-1b7676b3bf7a328653613734\",\"start_char\":0}"
end LegalCalendar.Candidate0006
