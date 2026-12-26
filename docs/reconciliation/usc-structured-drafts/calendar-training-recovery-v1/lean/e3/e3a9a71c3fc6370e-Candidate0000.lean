import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the survey queue is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "consult Elstavor" [i.constant "Storven Vale Steward", i.constant "Reef Examiner"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":102,\"source_id\":\"conditioned-rank-test-5212e9821e09cfc75c424e44\",\"start_char\":0}"
end LegalCalendar.Candidate0000
