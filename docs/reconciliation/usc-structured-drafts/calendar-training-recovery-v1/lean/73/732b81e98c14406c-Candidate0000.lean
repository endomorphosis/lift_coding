import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "mark" [i.constant "Jaskel Bridge Attendant", i.constant "copper stub"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"source-cue-dab48fb629e346cf3beb0f84\",\"start_char\":0}"
end LegalCalendar.Candidate0000
