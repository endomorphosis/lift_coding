import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "bring" [i.constant "Ossand Parcel Coordinator", i.constant "the duplicate logs"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":89,\"source_id\":\"ranktrain-norm-09e4ee0548f6c7d51bdc0168\",\"start_char\":0}"
end LegalCalendar.Candidate0007
