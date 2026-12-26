import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the tally is invalid"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "vote" [i.constant "Yelvarn Forest Custodian", i.constant "."] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"conditioned-rank-test-1ffea9016f7c94c9dc152ad3\",\"start_char\":0}"
end LegalCalendar.Candidate0004
