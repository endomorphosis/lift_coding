import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is invalid"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "read back" [i.constant "Quillfen Duty Marshal", i.constant "the sealed manifest"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":86,\"source_id\":\"object-presence-train-82a822985d510c2f772395a9\",\"start_char\":0}"
end LegalCalendar.Candidate0004
