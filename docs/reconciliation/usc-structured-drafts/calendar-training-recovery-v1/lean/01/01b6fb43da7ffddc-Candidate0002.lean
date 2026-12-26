import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the ink is dry"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "circulate" [i.constant "Myravel Reed Custodian", i.constant "the woven chart"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"fictional-flat-operand-holdout-cb8bcdbb4103228ad5deb90e\",\"start_char\":0}"
end LegalCalendar.Candidate0002
