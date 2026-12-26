import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "visit" [i.constant "The Arvel Safety Officer", i.constant "the Zelen Quay Assessor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":64,\"source_id\":\"contrast-norm-1c3b0d5f2c1f383aaaa98f52\",\"start_char\":0}"
end LegalCalendar.Candidate0003
