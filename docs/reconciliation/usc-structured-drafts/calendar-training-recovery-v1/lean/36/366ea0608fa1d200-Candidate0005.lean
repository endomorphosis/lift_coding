import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "tally" [i.constant "Caldrin Common Scribe", i.constant "the painted tokens"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"object-presence-train-4d057bc708c1d918f3f6ffe3\",\"start_char\":0}"
end LegalCalendar.Candidate0005
