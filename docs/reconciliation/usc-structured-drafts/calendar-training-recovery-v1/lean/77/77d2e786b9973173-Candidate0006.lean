import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the record is sealed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "accompany" [i.constant "The Quenfold Night Supervisor", i.constant "Pellovar"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":92,\"source_id\":\"ranktrain-norm-c664831f87670b27d5f6293a\",\"start_char\":0}"
end LegalCalendar.Candidate0006
