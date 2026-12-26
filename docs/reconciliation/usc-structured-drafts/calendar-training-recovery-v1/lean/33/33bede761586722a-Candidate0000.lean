import LegalQualified.Prelude
namespace LegalQualified.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "if notified"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "unless exempt"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 30 ∧ (fun t => i.atom "file" [i.constant "Officer", i.constant "report"] t) u)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":71,\"source_id\":\"example\",\"start_char\":0}"
end LegalQualified.Candidate0000
