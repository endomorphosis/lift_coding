import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "brief" [i.constant "Norlith Clay Recorder", i.constant "Esdrahl Orchard Assessor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"conditioned-rank-test-b25a133b6ff078ed6e022e4e\",\"start_char\":0}"
end LegalCalendar.Candidate0007
