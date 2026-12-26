import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "stand behind" [i.constant "The Sarveld Quarter Steward", i.constant "Tremvale Ledger Registrar"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":76,\"source_id\":\"ranktrain-norm-6b2189eec6c2ff33bf0455b5\",\"start_char\":0}"
end LegalCalendar.Candidate0005
