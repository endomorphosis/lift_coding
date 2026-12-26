import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the zennor permit is active"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the zennor exemption is active"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Zennor Permission Review Bureau", i.constant "the zennor register number 120"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":145,\"source_id\":\"grounding-train-bf0d0bf126ce014bd0d1\",\"start_char\":0}"
end LegalCalendar.Candidate0006
