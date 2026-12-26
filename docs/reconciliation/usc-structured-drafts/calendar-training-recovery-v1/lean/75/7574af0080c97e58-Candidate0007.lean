import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the docket is available"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "interrupt" [i.constant "Asterfell Review Marshal", i.constant "the burgundy witness"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":95,\"source_id\":\"object-presence-train-f6d7b7ab3961cc42dd6ca81e\",\"start_char\":0}"
end LegalCalendar.Candidate0007
