import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "look" [i.constant "Parfest Records Examiner", i.constant "for Rellom Dispatch Officer"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"ranktrain-norm-d8e7c0d9efc19fd74ee84a01\",\"start_char\":0}"
end LegalCalendar.Candidate0000
