import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit register is open"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "question Faldren" [i.constant "Embreth Ramp Auditor", i.constant "Route Assessor"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"conditioned-rank-test-ed38020dd87ae5f851e0ebab\",\"start_char\":0}"
end LegalCalendar.Candidate0001
