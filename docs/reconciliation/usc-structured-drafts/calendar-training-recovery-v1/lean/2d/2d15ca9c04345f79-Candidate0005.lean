import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "write down" [i.constant "Kerrith Port Scribe", i.constant "the berth codes"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"ranktrain-norm-96db960d3782dff3bf771901\",\"start_char\":0}"
end LegalCalendar.Candidate0005
