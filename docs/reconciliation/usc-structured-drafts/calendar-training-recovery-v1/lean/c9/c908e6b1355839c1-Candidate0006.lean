import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a vote occurs"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Lantern Bureau", i.constant "filing schedules"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":133,\"source_id\":\"natural-645b2fc7b9bc7ded\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the license expires"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Cobalt Registry", i.constant "assessment forms"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":133,\"source_id\":\"natural-645b2fc7b9bc7ded\",\"start_char\":0}"
end LegalCalendar.Candidate0006
