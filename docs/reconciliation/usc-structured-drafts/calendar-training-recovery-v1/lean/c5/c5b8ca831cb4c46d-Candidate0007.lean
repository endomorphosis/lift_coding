import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the mereford permit is active"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Mereford Registry", i.constant "the mereford register number 110"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":106,\"source_id\":\"grounding-train-bd8a61c976b1121f3a27\",\"start_char\":0}"
end LegalCalendar.Candidate0007
