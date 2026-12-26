import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify Ixavren Spindle" [i.constant "Quorli Loom Assessor", i.constant "Custodian"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"fictional-joint-holdout-4348ccbb6cf1f05e03567a99\",\"start_char\":0}"
end LegalCalendar.Candidate0006
