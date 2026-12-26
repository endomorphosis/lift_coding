import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an objection is received"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish application" [i.constant "Port Services Clerk", i.constant "files"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":88,\"source_id\":\"coordinate-rehearsal-fae2124c37d9761119c6\",\"start_char\":0}"
end LegalCalendar.Candidate0007
