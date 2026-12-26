import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "facility is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"flat-countermodel:waiver\",\"start_char\":0}"
end LegalCalendar.Candidate0007
