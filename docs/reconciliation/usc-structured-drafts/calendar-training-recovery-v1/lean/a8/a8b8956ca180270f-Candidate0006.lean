import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the schedule is approved"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the license expires"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Port Assessor", i.constant "the dispatch register"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":106,\"source_id\":\"coordinate-rehearsal-6a5b597ff44312df1121\",\"start_char\":0}"
end LegalCalendar.Candidate0006
