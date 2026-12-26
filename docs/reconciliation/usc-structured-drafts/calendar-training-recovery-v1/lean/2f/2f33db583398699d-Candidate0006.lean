import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a report is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "The Materials Committee", i.constant "monthly reports"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":89,\"source_id\":\"coordinate-rehearsal-2d653508a839160012de\",\"start_char\":0}"
end LegalCalendar.Candidate0006
