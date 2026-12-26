import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the schedule is approved"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "an exemption is available"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "disclose" [i.constant "the Materials Committee", i.constant "the dated receipts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":124,\"source_id\":\"coordinate-rehearsal-675c73cd855b34ea7cfe\",\"start_char\":0}"
end LegalCalendar.Candidate0007
