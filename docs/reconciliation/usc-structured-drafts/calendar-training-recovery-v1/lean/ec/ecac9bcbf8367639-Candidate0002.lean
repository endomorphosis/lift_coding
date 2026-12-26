import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the docket is available"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "interrupt" [i.constant "Asterfell Review Marshal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":74,\"source_id\":\"object-presence-train-1438341bca9040716b13fb0d\",\"start_char\":0}"
end LegalCalendar.Candidate0002
