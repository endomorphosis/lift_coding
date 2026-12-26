import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry forward" [i.constant "Harbor Slate Recorder", i.constant "the cedar docket"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"flat-eval-4834d4ba40ddbdd531e677dd\",\"start_char\":0}"
end LegalCalendar.Candidate0005
