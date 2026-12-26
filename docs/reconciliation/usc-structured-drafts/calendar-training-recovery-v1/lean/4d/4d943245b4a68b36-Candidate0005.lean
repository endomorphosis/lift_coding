import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "an audit is open"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "an exhibit is sealed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "The Intake Clerk", i.constant "service logs"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":192,\"source_id\":\"natural-66510cff2b0d822b\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a request is pending"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "a notice expires"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Community Records Board", i.constant "transfer sheets"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":192,\"source_id\":\"natural-66510cff2b0d822b\",\"start_char\":0}"
end LegalCalendar.Candidate0005
