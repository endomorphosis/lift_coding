import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the license expires"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "verify" [i.constant "The Provincial Custodian", i.constant "sealed permit notices"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":86,\"source_id\":\"coordinate-rehearsal-60ad19299ac9467816be\",\"start_char\":0}"
end LegalCalendar.Candidate0005
