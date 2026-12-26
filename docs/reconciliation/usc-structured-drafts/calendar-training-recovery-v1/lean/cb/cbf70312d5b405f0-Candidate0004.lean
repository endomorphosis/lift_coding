import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "Weaver" [i.constant "Celmor Badge", i.constant "label juniper token"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":46,\"source_id\":\"source-cue-1fa4431aea15eb32df060bdb\",\"start_char\":0}"
end LegalCalendar.Candidate0004
