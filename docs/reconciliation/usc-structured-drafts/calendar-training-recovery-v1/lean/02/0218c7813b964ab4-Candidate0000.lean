import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the seal is intact"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hand over" [i.constant "Selnori Thread Warden", i.constant "the blue spool"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":75,\"source_id\":\"fictional-flat-operand-holdout-2738d6edc02f0af94e9cd5e7\",\"start_char\":0}"
end LegalCalendar.Candidate0000
