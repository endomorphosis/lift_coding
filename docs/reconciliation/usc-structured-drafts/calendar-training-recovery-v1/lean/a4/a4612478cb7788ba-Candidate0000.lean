import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon" [i.constant "Gelvor Dock Sentry", i.constant "Faelix Ramp Officer"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"source-cue-f883f26371ee112aa99acb0c\",\"start_char\":0}"
end LegalCalendar.Candidate0000
