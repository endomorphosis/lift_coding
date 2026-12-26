import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the oakmere permit is active"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the oakmere exemption is active"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Oakmere Permission Review Bureau", i.constant "the oakmere register number 112"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":153,\"source_id\":\"grounding-train-b3f51fb6fc9d1bd186cd\",\"start_char\":0}"
end LegalCalendar.Candidate0004
