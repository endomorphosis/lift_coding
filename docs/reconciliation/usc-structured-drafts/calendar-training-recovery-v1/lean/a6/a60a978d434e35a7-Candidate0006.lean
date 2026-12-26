import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a booth is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pass" [i.constant "The Varlane Intake Curator", i.constant "the entry cards"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":89,\"source_id\":\"contrast-norm-ff904cb70e5002b82abed933\",\"start_char\":0}"
end LegalCalendar.Candidate0006
