import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "tally" [i.constant "Caldrin Common Scribe"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":32,\"source_id\":\"object-presence-train-70fc13db02ad38224c8b13ab\",\"start_char\":0}"
end LegalCalendar.Candidate0003
