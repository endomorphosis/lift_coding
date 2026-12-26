import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the record is sealed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "accompany" [i.constant "Pellovar", i.constant "The Quenfold Night Supervisor"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":92,\"source_id\":\"ranktrain-norm-6466bf57203f64a7d0582c41\",\"start_char\":0}"
end LegalCalendar.Candidate0004
