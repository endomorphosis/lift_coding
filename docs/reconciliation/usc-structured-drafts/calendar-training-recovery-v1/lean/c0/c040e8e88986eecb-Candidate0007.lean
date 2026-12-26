import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon Gelvor" [i.constant "Faelix Ramp Officer", i.constant "Dock Sentry"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"source-cue-54fd248c308b9769bfbea461\",\"start_char\":0}"
end LegalCalendar.Candidate0007
