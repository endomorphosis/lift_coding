import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is invalid"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "read back" [i.constant "Quillfen Duty Marshal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":66,\"source_id\":\"object-presence-train-cc43beffe270123d79e3e702\",\"start_char\":0}"
end LegalCalendar.Candidate0000
