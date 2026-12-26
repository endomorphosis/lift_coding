import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the southmere permit is active"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the southmere exemption is active"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "Southmere May Office", i.constant "the southmere register number 135"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":156,\"source_id\":\"grounding-train-ea7c7e486e096756ab48\",\"start_char\":0}"
end LegalCalendar.Candidate0003
