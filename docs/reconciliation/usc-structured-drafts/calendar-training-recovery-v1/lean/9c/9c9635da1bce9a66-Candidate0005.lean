import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the seal is intact"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hand over" [i.constant "Selnori Thread Warden", i.constant "the blue spool"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":73,\"source_id\":\"fictional-flat-operand-holdout-2322cec526fa6fd6045dd5a9\",\"start_char\":0}"
end LegalCalendar.Candidate0005
