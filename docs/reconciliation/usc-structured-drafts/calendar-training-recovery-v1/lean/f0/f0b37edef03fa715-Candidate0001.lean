import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry" [i.constant "Harbor Slate Recorder", i.constant "the cedar"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"flat-eval-9246689e00a4870c84fef4d3\",\"start_char\":0}"
end LegalCalendar.Candidate0001
