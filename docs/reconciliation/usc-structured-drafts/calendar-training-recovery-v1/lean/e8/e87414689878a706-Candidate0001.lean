import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the warning flag is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "report" [i.constant "Ossraven Signal Warden"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"conditioned-rank-test-9b50a6700fc506a0c7afc445\",\"start_char\":0}"
end LegalCalendar.Candidate0001
