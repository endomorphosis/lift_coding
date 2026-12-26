import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "open" [i.constant "Norstenn Storekeeper", i.constant "the storage bins"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":85,\"source_id\":\"ranktrain-norm-d017804413be8eb037d49f5c\",\"start_char\":0}"
end LegalCalendar.Candidate0005
