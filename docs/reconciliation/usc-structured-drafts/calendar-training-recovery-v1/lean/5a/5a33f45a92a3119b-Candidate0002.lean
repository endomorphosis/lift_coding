import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the evidence bay is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "place" [i.constant "Velnor Span Keeper", i.constant "the bronze ledger"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":90,\"source_id\":\"conditioned-rank-test-089fb6618191065d25623a28\",\"start_char\":0}"
end LegalCalendar.Candidate0002
