import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "Ixavren Spindle Custodian", i.constant "Quorli Loom Assessor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"fictional-joint-holdout-ef5961a619f71dfd8217618f\",\"start_char\":0}"
end LegalCalendar.Candidate0004
