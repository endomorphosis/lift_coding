import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "bring back" [i.constant "Ossand Parcel Coordinator", i.constant "the duplicate logs"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":94,\"source_id\":\"ranktrain-norm-c318263daeb59f80a0f09652\",\"start_char\":0}"
end LegalCalendar.Candidate0003
