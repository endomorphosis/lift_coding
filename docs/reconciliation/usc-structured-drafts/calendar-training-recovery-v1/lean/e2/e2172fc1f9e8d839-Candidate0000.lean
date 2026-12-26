import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the evidence bay is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "place in" [i.constant "Velnor Span Keeper", i.constant "safekeeping the bronze ledger"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":105,\"source_id\":\"conditioned-rank-test-90735f07c3c14c1c4c4ed599\",\"start_char\":0}"
end LegalCalendar.Candidate0000
