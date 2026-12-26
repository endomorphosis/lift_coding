import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the survey queue is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "consult Storven" [i.constant "Elstavor Reef Examiner", i.constant "Vale Steward"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":102,\"source_id\":\"conditioned-rank-test-d4bc62fc1ea6495bdda36b80\",\"start_char\":0}"
end LegalCalendar.Candidate0002
