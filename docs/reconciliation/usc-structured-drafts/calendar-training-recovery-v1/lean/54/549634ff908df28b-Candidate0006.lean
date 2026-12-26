import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a receipt is recorded"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the license expires"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Oak Utilities Office", i.constant "inspection summaries"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":107,\"source_id\":\"coordinate-rehearsal-d3295bfbcb5b2be7edbb\",\"start_char\":0}"
end LegalCalendar.Candidate0006
