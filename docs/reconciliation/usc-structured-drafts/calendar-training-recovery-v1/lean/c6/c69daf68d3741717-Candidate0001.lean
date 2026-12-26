import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the warning flag is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "report" [i.constant "Ossraven Signal Warden must", i.constant "the cracked marker"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":84,\"source_id\":\"conditioned-rank-test-6064c5ae6ad50b952f872f64\",\"start_char\":0}"
end LegalCalendar.Candidate0001
