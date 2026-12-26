import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is incomplete"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "Editor" [i.constant "Cedravin Moor", i.constant "publish"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":78,\"source_id\":\"conditioned-rank-test-ef5257eaa6ca210875ff48b5\",\"start_char\":0}"
end LegalCalendar.Candidate0007
