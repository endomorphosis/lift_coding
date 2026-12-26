import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry forward" [i.constant "Calvorn Mosaic Custodian", i.constant "the alder warrant"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":67,\"source_id\":\"conditioned-rank-test-f486007e79dba32402089491\",\"start_char\":0}"
end LegalCalendar.Candidate0007
