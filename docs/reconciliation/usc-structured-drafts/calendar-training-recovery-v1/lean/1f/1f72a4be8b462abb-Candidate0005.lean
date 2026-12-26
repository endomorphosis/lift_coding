import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the mereford permit is active"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Mereford Registry", i.constant "the mereford register number 110"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":101,\"source_id\":\"grounding-train-176d21da10ee8902d575\",\"start_char\":0}"
end LegalCalendar.Candidate0005
