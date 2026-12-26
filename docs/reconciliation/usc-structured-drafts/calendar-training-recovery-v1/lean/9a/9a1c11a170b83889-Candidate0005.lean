import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a notice is filed"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "contact Eldross" [i.constant "Durnfold", i.constant "Wharf Superintendent"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":81,\"source_id\":\"ranktrain-norm-04f3cfafa8788f6039f9a42c\",\"start_char\":0}"
end LegalCalendar.Candidate0005
