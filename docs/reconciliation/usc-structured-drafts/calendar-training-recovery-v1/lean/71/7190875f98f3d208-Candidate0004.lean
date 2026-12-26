import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is unavailable"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the signature is invalid"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "the Field Reviewer", i.constant "the dated receipts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":124,\"source_id\":\"coordinate-rehearsal-33924d4db7cdb3e165fe\",\"start_char\":0}"
end LegalCalendar.Candidate0004
