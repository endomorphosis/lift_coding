import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is incomplete"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Cedravin Moor Editor", i.constant "the green docket"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":95,\"source_id\":\"conditioned-rank-test-f8921e35cf2db30b50609f71\",\"start_char\":0}"
end LegalCalendar.Candidate0006
