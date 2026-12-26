import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a waiver is available"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "an objection is filed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "disclose" [i.constant "The Public Examiner", i.constant "sealed summaries"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":191,\"source_id\":\"natural-c57c566115a517dd\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the period expires"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Maple Compliance Office", i.constant "payment vouchers"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":191,\"source_id\":\"natural-c57c566115a517dd\",\"start_char\":0}"
end LegalCalendar.Candidate0000
