import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the deposit is approved"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold" [i.constant "Dovastin Slip Curator", i.constant "in escrow the jade seal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"conditioned-rank-test-c59557d4d928ddbfd0e58214\",\"start_char\":0}"
end LegalCalendar.Candidate0002
