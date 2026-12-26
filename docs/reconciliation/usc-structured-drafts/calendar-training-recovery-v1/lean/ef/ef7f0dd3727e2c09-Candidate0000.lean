import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a directive applies"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the docket is closed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "The Cedar Council", i.constant "monthly reports"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":102,\"source_id\":\"coordinate-rehearsal-89d3a59f7b4acd53eb60\",\"start_char\":0}"
end LegalCalendar.Candidate0000
