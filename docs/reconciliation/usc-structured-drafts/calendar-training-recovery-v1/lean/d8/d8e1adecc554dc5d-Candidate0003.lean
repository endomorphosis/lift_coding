import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the delivery is pending"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "watch" [i.constant "Jervold Supervisor", i.constant "over Kalmerr Evidence Clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":100,\"source_id\":\"ranktrain-norm-6afff0651902a2ed72eb101b\",\"start_char\":0}"
end LegalCalendar.Candidate0003
