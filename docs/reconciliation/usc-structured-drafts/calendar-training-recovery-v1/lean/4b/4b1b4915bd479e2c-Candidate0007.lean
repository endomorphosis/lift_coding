import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "look" [i.constant "Rellom Dispatch Officer", i.constant "for Parfest Records Examiner"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"ranktrain-norm-cd4b7d13d717e62d3f910bea\",\"start_char\":0}"
end LegalCalendar.Candidate0007
