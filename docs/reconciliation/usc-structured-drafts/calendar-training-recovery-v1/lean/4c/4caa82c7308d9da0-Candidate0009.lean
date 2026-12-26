import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the tray is closed"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "set aside" [i.constant "Orvalune Frost Monitor", i.constant "the chalk token"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":75,\"source_id\":\"fictional-flat-operand-holdout-25a1e1fb355ecf527ac5b8fe\",\"start_char\":0}"
end LegalCalendar.Candidate0009
