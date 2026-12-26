import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the signature is invalid"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "disclose" [i.constant "Market Inspector", i.constant "monthly reports"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":83,\"source_id\":\"coordinate-rehearsal-f80eb4ce337f03d908af\",\"start_char\":0}"
end LegalCalendar.Candidate0006
