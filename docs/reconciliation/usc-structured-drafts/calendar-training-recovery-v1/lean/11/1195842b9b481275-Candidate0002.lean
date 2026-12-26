import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a register is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Pine Crossing Panel", i.constant "annual statistics"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":77,\"source_id\":\"natural-9fc46cdfceb90b91\",\"start_char\":0}"
end LegalCalendar.Candidate0002
