import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the record is sealed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "warn" [i.constant "Taldmere Audit Steward", i.constant "The Urvendale Intake Clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"ranktrain-norm-4bf8a3fc43352d83d3b8a12c\",\"start_char\":0}"
end LegalCalendar.Candidate0005
