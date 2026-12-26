import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a permit is invalid"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "disclose" [i.constant "District Review Panel", i.constant "route summaries"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":147,\"source_id\":\"natural-a169b1acee171d72\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 6 ∧ (fun t => i.atom "submit" [i.constant "The Market Registrar", i.constant "signed inventories"] t) u))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":147,\"source_id\":\"natural-a169b1acee171d72\",\"start_char\":0}"
end LegalCalendar.Candidate0006
