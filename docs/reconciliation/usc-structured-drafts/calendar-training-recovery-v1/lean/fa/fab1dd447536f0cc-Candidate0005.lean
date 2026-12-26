import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "crease" [i.constant "Harveth Signal Keeper", i.constant "mulberry ribbon"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"source-cue-b94869bca820ef2586720e51\",\"start_char\":0}"
end LegalCalendar.Candidate0005
