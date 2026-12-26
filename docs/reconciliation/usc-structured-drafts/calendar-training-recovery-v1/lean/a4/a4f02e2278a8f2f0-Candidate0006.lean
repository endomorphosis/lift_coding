import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the oakmere permit is active"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the oakmere exemption is active"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Oakmere Permission Review Bureau", i.constant "the oakmere register number 112"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"grounding-train-530591318420aa70a6d9\",\"start_char\":0}"
end LegalCalendar.Candidate0006
