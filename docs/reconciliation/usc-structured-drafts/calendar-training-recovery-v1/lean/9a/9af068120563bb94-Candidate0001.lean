import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "duplicate" [i.constant "Tarnfold Keeper", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":35,\"source_id\":\"flat-eval-e341c2c7e516620446f5d71e\",\"start_char\":0}"
end LegalCalendar.Candidate0001
