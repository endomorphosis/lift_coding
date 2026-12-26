import LegalCalendar.Candidate0000
import LegalCalendar.Candidate0001
import LegalCalendar.Candidate0002
import LegalCalendar.Candidate0003

open LegalCalendar

theorem flatReadback000 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (let t := origin; i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] u) t) := rfl
#print axioms flatReadback000

theorem flatReadback001 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = (let t := origin; i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "Élan Office", i.constant "expense sheets"] u) t) := rfl
#print axioms flatReadback001

theorem flatReadback002 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (let t := origin; ((¬ (i.atom "declared_qualifier" [i.constant "an invoice is valid"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "The Lookout", i.constant "return receipts"] u) t) := rfl
#print axioms flatReadback002

theorem flatReadback003 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (let t := origin; ((¬ (i.atom "declared_qualifier" [i.constant "an authorization expires"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Palisade Registry", i.constant "delivery logs"] u) t) := rfl
#print axioms flatReadback003

theorem flatReadback004 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_1 i origin = (let t := origin; ((¬ (i.atom "declared_qualifier" [i.constant "a ballot is approved"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "Registry" [i.constant "Palisade", i.constant "archive amended notices"] u) t) := rfl
#print axioms flatReadback004

theorem flatReadback005 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (let t := origin; i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] u) t) := rfl
#print axioms flatReadback005

theorem flatReadback006 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_1 i origin = (let t := origin; i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "Élan Office", i.constant "expense sheets"] u) t) := rfl
#print axioms flatReadback006
