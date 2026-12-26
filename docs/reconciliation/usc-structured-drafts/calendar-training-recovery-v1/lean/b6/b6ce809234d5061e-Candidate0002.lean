import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a booth is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pass on" [i.constant "The Varlane Intake Curator", i.constant "the entry cards"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":92,\"source_id\":\"contrast-norm-0dcd945d293847cb1966fda7\",\"start_char\":0}"
end LegalCalendar.Candidate0002
