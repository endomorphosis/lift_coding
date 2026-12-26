import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "brief" [i.constant "Esdrahl Orchard Assessor", i.constant "Norlith Clay Recorder"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"conditioned-rank-test-e2a989eea55d2ad04f37d40b\",\"start_char\":0}"
end LegalCalendar.Candidate0002
