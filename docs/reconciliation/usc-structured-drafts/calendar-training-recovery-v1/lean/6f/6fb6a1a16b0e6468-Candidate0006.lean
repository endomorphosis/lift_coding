import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "label" [i.constant "Celmor Badge", i.constant "twice juniper token"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":52,\"source_id\":\"source-cue-13cd0df82b47feb4bdbad8e7\",\"start_char\":0}"
end LegalCalendar.Candidate0006
