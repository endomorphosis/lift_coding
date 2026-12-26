import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "visit" [i.constant "The Zelen Quay Assessor", i.constant "the Arvel Safety Officer"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":64,\"source_id\":\"contrast-norm-043ab8924c4f682fb0c6a433\",\"start_char\":0}"
end LegalCalendar.Candidate0001
