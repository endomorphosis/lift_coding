import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sign" [i.constant "Quendrill Courtyard Clerk", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":37,\"source_id\":\"conditioned-rank-test-8bcfd8531e040c6cc3882b6c\",\"start_char\":0}"
end LegalCalendar.Candidate0005
