import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a petition is approved"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Terrace Council", i.constant "payment records"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":153,\"source_id\":\"natural-8fba00b5830288a9\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an order is inactive"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Terrace Council", i.constant "transfer cards"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":153,\"source_id\":\"natural-8fba00b5830288a9\",\"start_char\":0}"
end LegalCalendar.Candidate0002
