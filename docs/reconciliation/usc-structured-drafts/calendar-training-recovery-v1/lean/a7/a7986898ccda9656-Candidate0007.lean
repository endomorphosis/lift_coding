import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the tally is invalid"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "vote" [i.constant "Yelvarn Forest Custodian", i.constant "the assigned proxy"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":84,\"source_id\":\"conditioned-rank-test-9f5f1df7b13e17e6700a217d\",\"start_char\":0}"
end LegalCalendar.Candidate0007
