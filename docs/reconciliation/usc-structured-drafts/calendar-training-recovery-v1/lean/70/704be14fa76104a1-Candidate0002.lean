import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the gate is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "call back" [i.constant "Garvynn Intake Agent", i.constant "Ternroft"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":81,\"source_id\":\"ranktrain-norm-d6c7c0e4a0af69e975cbc7f5\",\"start_char\":0}"
end LegalCalendar.Candidate0002
