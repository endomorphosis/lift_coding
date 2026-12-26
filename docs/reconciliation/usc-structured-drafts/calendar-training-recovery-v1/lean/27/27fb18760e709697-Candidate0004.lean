import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the index is valid"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "record" [i.constant "the Cárdenas Examiner", i.constant "."] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":68,\"source_id\":\"flat-eval-a4d35ca2d281a2f4e7197cef\",\"start_char\":0}"
end LegalCalendar.Candidate0004
