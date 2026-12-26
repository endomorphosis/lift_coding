import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is complete"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "clean" [i.constant "The Marnvale Depot", i.constant "the intake"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":78,\"source_id\":\"ranktrain-norm-9ce42fbe07cff68f8c758908\",\"start_char\":0}"
end LegalCalendar.Candidate0007
