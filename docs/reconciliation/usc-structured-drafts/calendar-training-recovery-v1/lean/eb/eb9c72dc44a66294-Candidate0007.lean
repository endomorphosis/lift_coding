import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an objection is received"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "County Audit Division", i.constant "staff bulletins"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":93,\"source_id\":\"coordinate-rehearsal-cfa9823c48be997f269e\",\"start_char\":0}"
end LegalCalendar.Candidate0007
