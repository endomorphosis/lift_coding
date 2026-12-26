import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "etch" [i.constant "Norveth Kiln Reader", i.constant "flint strip"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":45,\"source_id\":\"source-cue-048f2752f4842eac378a6ebf\",\"start_char\":0}"
end LegalCalendar.Candidate0001
