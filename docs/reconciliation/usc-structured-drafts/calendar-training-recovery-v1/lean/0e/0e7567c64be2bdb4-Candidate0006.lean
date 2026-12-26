import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a permit is filed"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "verify" [i.constant "Market Inspector", i.constant "all appointment cards"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":81,\"source_id\":\"coordinate-rehearsal-00cc158a8e522015106d\",\"start_char\":0}"
end LegalCalendar.Candidate0006
