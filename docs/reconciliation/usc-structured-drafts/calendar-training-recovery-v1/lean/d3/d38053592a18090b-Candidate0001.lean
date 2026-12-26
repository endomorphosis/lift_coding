import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "bring" [i.constant "Ossand Parcel Coordinator", i.constant "back the duplicate logs"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":94,\"source_id\":\"ranktrain-norm-c318263daeb59f80a0f09652\",\"start_char\":0}"
end LegalCalendar.Candidate0001
