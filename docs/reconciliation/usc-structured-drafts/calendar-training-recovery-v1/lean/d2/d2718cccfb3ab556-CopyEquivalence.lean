import LegalCalendar
open LegalCalendar

theorem copyEquivalence0000 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774008 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "dispatch_started" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "retain" [i.constant "agency", i.constant "record"] response) trigger)) := rfl
#print axioms copyEquivalence0000

theorem copyEquivalence0001 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 778396 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "listing_frozen" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "publish" [i.constant "office", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0001

theorem copyEquivalence0002 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776930 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "register_activated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "attach" [i.constant "claims_examiner", i.constant "transfer_journal"] response) trigger)) := rfl
#print axioms copyEquivalence0002

theorem copyEquivalence0003 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774374 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "folio_assigned" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "scan" [i.constant "reviewer", i.constant "warrant"] response) trigger)) := rfl
#print axioms copyEquivalence0003

theorem copyEquivalence0004 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775469 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "counter_opened" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "publish" [i.constant "board", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0004

theorem copyEquivalence0005 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776929 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "section_marked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "file" [i.constant "agency", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0005

theorem copyEquivalence0006 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775940 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "review_concluded" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "inspector", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0006

theorem copyEquivalence0007 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775469 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "counter_opened" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "publish" [i.constant "board", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0007

theorem copyEquivalence0008 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776929 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "section_marked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "forward" [i.constant "route_coordinator", i.constant "arrival_digest"] response) trigger)) := rfl
#print axioms copyEquivalence0008

theorem copyEquivalence0009 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774008 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "dispatch_started" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "retain" [i.constant "agency", i.constant "record"] response) trigger)) := rfl
#print axioms copyEquivalence0009

theorem copyEquivalence0010 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 778396 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "listing_frozen" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "publish" [i.constant "office", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0010

theorem copyEquivalence0011 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 777602 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "intake_confirmed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "publish" [i.constant "inspector", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0011

theorem copyEquivalence0012 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 777602 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "intake_confirmed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "publish" [i.constant "inspector", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0012

theorem copyEquivalence0013 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775469 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "counter_opened" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "stamp" [i.constant "clerk", i.constant "docket"] response) trigger)) := rfl
#print axioms copyEquivalence0013

theorem copyEquivalence0014 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0014.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776930 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "register_activated" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "retain" [i.constant "board", i.constant "record"] response) trigger)) := rfl
#print axioms copyEquivalence0014

theorem copyEquivalence0015 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0015.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775940 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "review_concluded" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "inspector", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0015

theorem copyEquivalence0016 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0016.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776929 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "section_marked" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "file" [i.constant "agency", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0016

theorem copyEquivalence0017 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0017.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775469 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "counter_opened" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "stamp" [i.constant "clerk", i.constant "docket"] response) trigger)) := rfl
#print axioms copyEquivalence0017

theorem copyEquivalence0018 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0018.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 775940 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "review_concluded" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "label" [i.constant "curator", i.constant "parcel"] response) trigger)) := rfl
#print axioms copyEquivalence0018

theorem copyEquivalence0019 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0019.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774374 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "folio_assigned" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "file" [i.constant "office", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0019

theorem copyEquivalence0020 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0020.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776930 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "register_activated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "retain" [i.constant "board", i.constant "record"] response) trigger)) := rfl
#print axioms copyEquivalence0020

theorem copyEquivalence0021 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0021.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774374 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "folio_assigned" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "scan" [i.constant "reviewer", i.constant "warrant"] response) trigger)) := rfl
#print axioms copyEquivalence0021

theorem copyEquivalence0022 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0022.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774374 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "folio_assigned" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "file" [i.constant "office", i.constant "notice"] response) trigger)) := rfl
#print axioms copyEquivalence0022

theorem copyEquivalence0023 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0023.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 778396 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "listing_frozen" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "publish" [i.constant "office", i.constant "report"] response) trigger)) := rfl
#print axioms copyEquivalence0023

theorem copyEquivalence0024 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0024.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774008 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "dispatch_started" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "map" [i.constant "surveyor", i.constant "easement"] response) trigger)) := rfl
#print axioms copyEquivalence0024

theorem copyEquivalence0025 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0025.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 777602 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "intake_confirmed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "bundle" [i.constant "panel_secretary", i.constant "hearing_packet"] response) trigger)) := rfl
#print axioms copyEquivalence0025

theorem copyEquivalence0026 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0026.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 774008 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "dispatch_started" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "map" [i.constant "surveyor", i.constant "easement"] response) trigger)) := rfl
#print axioms copyEquivalence0026

theorem copyEquivalence0027 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0027.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 777602 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "intake_confirmed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "bundle" [i.constant "panel_secretary", i.constant "hearing_packet"] response) trigger)) := rfl
#print axioms copyEquivalence0027

theorem copyEquivalence0028 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0028.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 778396 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "listing_frozen" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "tally" [i.constant "treasury_liaison", i.constant "deposit_slip"] response) trigger)) := rfl
#print axioms copyEquivalence0028

theorem copySwappedRolesRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776930 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "register_activated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "attach" [i.constant "transfer_journal", i.constant "claims_examiner"] response) trigger)) from rfl)
  exact True.intro
#print axioms copySwappedRolesRefused

theorem copyChangedActionRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 776930 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "register_activated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "different_approved_action" [i.constant "claims_examiner", i.constant "transfer_journal"] response) trigger)) from rfl)
  exact True.intro
#print axioms copyChangedActionRefused
