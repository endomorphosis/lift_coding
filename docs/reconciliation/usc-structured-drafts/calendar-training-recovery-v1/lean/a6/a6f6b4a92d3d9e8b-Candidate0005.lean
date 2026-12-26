import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a permit expires"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "file" [i.constant "The Board", i.constant "reports"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"erased_exception_kept\",\"start_char\":0}"
end LegalCalendar.Candidate0005
