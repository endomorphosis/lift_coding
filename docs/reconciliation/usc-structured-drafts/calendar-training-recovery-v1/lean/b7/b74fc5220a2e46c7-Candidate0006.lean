import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is unavailable"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "the Birch Directorate", i.constant "the dispatch register"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"coordinate-rehearsal-7b1d2ced2ca966bdb00c\",\"start_char\":0}"
end LegalCalendar.Candidate0006
