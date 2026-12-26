import LegalCalendar
open LegalCalendar

def kernelReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward000ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin =
    kernelReference000 Entity Agent i origin :=
  rfl
#print axioms kernelReward000ODirect

theorem kernelReward000ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin =
    kernelReference000 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward000ODetour

theorem kernelReward000PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward000PDirect

theorem kernelReward000PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward000PDetour

theorem kernelReward000FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward000FDirect

theorem kernelReward000FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward000FDetour

def kernelReference001 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward001ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward001ODirect

theorem kernelReward001ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward001ODetour

theorem kernelReward001PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin =
    kernelReference001 Entity Agent i origin :=
  rfl
#print axioms kernelReward001PDirect

theorem kernelReward001PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin =
    kernelReference001 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward001PDetour

theorem kernelReward001FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward001FDirect

theorem kernelReward001FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward001FDetour

def kernelReference002 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward002ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward002ODirect

theorem kernelReward002ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward002ODetour

theorem kernelReward002PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward002PDirect

theorem kernelReward002PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward002PDetour

theorem kernelReward002FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin =
    kernelReference002 Entity Agent i origin :=
  rfl
#print axioms kernelReward002FDirect

theorem kernelReward002FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin =
    kernelReference002 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward002FDetour

