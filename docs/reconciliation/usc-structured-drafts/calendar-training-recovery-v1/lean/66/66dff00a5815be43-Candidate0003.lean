import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sign" [i.constant "Quendrill Courtyard Clerk", i.constant "the etched roster"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"conditioned-rank-test-5a027dc2d43137d6d68e80a0\",\"start_char\":0}"
end LegalCalendar.Candidate0003
