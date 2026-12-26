import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the deposit is approved"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold" [i.constant "Dovastin Slip Curator", i.constant "the jade seal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":81,\"source_id\":\"conditioned-rank-test-68778d5dfec09ed2a8a85b7f\",\"start_char\":0}"
end LegalCalendar.Candidate0007
