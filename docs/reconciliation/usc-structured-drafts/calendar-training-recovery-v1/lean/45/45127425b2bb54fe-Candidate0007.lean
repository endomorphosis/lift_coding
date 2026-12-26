import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "open up" [i.constant "Norstenn Storekeeper", i.constant "the storage bins"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":88,\"source_id\":\"ranktrain-norm-e8892e6cee00b4ff62986dde\",\"start_char\":0}"
end LegalCalendar.Candidate0007
