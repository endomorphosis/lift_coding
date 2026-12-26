import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the ink is dry"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "circulate" [i.constant "Reed Custodian", i.constant "the chart"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":136,\"source_id\":\"fixture:flat-action-phrases\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the seal is intact"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hand over" [i.constant "Thread Warden", i.constant "the spool"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":136,\"source_id\":\"fixture:flat-action-phrases\",\"start_char\":0}"
end LegalCalendar.Candidate0000
