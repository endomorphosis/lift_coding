import IPFSLogic.Native
import IPFSLogic.Core
import IPFSLogic.TDFOL
import IPFSLogic.DCEC
import IPFSLogic.FrameLogic
import IPFSLogic.Actions
import IPFSLogic.Datalog
import IPFSLogic.USCode.Fiscal
import IPFSLogic.USCode.Reading
import IPFSLogic.USCode.Scope
import IPFSLogic.USCode.Workflow
import IPFSLogic.USCode.Notice
import IPFSLogic.USCode.Ground
import IPFSLogic.Propositional
import IPFSLogic.Attitudes
import IPFSLogic.Agency
import IPFSLogic.Norms
import IPFSLogic.FixedPoint
import IPFSLogic.Argumentation
import IPFSLogic.Horn
import IPFSLogic.Authority
import IPFSLogic.Defaults
import IPFSLogic.Description
import IPFSLogic.Program
import IPFSLogic.Resources
import IPFSLogic.Parallel
import IPFSLogic.Sessions
import IPFSLogic.Provenance
import IPFSLogic.Measures
import IPFSLogic.Dependent
import IPFSLogic.Finite
import IPFSLogic

#print axioms IPFSLogic.entail_trans
#print axioms IPFSLogic.modus_ponens
#print axioms IPFSLogic.eliminate_all
#print axioms IPFSLogic.introduce_some
#print axioms IPFSLogic.all_any_witness
#print axioms IPFSLogic.box_mono
#print axioms IPFSLogic.normal_K
#print axioms IPFSLogic.reflexive_T
#print axioms IPFSLogic.transitive_four
#print axioms IPFSLogic.serial_D
#print axioms IPFSLogic.empty_access
#print axioms IPFSLogic.always_now
#print axioms IPFSLogic.always_step
#print axioms IPFSLogic.always_mono
#print axioms IPFSLogic.invariant
#print axioms IPFSLogic.until_requires_witness
#print axioms IPFSLogic.until_includes_now
#print axioms IPFSLogic.weak_unfulfilled
#print axioms IPFSLogic.universal_time
#print axioms IPFSLogic.rotating_witness
#print axioms IPFSLogic.TDFOL.fresh
#print axioms IPFSLogic.TDFOL.unrelated
#print axioms IPFSLogic.TDFOL.instantiate
#print axioms IPFSLogic.TDFOL.exists_of_instance
#print axioms IPFSLogic.TDFOL.obligation_is_permissible
#print axioms IPFSLogic.TDFOL.ban_excludes_permission
#print axioms IPFSLogic.TDFOL.standing_duty
#print axioms IPFSLogic.TDFOL.duty_without_compliance
#print axioms IPFSLogic.TDFOL.within_iff
#print axioms IPFSLogic.TDFOL.deadline_endpoint
#print axioms IPFSLogic.TDFOL.obligation_forall
#print axioms IPFSLogic.TDFOL.permission_quantifier_scope
#print axioms IPFSLogic.TDFOL.exception_scope
#print axioms IPFSLogic.DCEC.cognitive_detachment
#print axioms IPFSLogic.DCEC.factive
#print axioms IPFSLogic.DCEC.knowledge_to_belief
#print axioms IPFSLogic.DCEC.known_duty
#print axioms IPFSLogic.DCEC.adopt_conclusion
#print axioms IPFSLogic.DCEC.mistaken_belief
#print axioms IPFSLogic.DCEC.after_initiation
#print axioms IPFSLogic.DCEC.after_termination
#print axioms IPFSLogic.DCEC.inertia
#print axioms IPFSLogic.DCEC.remembers_effect
#print axioms IPFSLogic.DCEC.holds_supported
#print axioms IPFSLogic.DCEC.clipping_agreement
#print axioms IPFSLogic.DCEC.zero_boundary
#print axioms IPFSLogic.FrameLogic.emitter_contract
#print axioms IPFSLogic.FrameLogic.sound
#print axioms IPFSLogic.FrameLogic.scalar_unique
#print axioms IPFSLogic.FrameLogic.reject_collision
#print axioms IPFSLogic.FrameLogic.field_is_not_scalar
#print axioms IPFSLogic.TLA.enabled_of_occurs
#print axioms IPFSLogic.TLA.strong_implies_weak
#print axioms IPFSLogic.TLA.preserve
#print axioms IPFSLogic.TLA.safety
#print axioms IPFSLogic.TLA.bounded_safety
#print axioms IPFSLogic.TLA.every_bound
#print axioms IPFSLogic.TLA.refinement
#print axioms IPFSLogic.TLA.stutter_can_hide_change
#print axioms IPFSLogic.TLA.enabled_without_progress
#print axioms IPFSLogic.Datalog.closed
#print axioms IPFSLogic.Datalog.least
#print axioms IPFSLogic.Datalog.monotone
#print axioms IPFSLogic.Datalog.premises
#print axioms IPFSLogic.Datalog.ready_of_all
#print axioms IPFSLogic.Datalog.added
#print axioms IPFSLogic.Datalog.kept
#print axioms IPFSLogic.Datalog.step_extends
#print axioms IPFSLogic.Datalog.fires
#print axioms IPFSLogic.Datalog.step_sound
#print axioms IPFSLogic.Datalog.run_sound
#print axioms IPFSLogic.Datalog.run_extends
#print axioms IPFSLogic.Datalog.saturated
#print axioms IPFSLogic.Datalog.no_unsupported_cycle
#print axioms IPFSLogic.Datalog.checked_closed
#print axioms IPFSLogic.Datalog.exact_if_closed
#print axioms IPFSLogic.Datalog.positive_sound
#print axioms IPFSLogic.Datalog.negative_sound
#print axioms IPFSLogic.Datalog.bounded_answers
#print axioms IPFSLogic.Datalog.unsupported_pair
#print axioms IPFSLogic.USCode.Fiscal.checked
#print axioms IPFSLogic.USCode.Fiscal.lossless
#print axioms IPFSLogic.USCode.Fiscal.no_truncation
#print axioms IPFSLogic.USCode.Fiscal.reparsed
#print axioms IPFSLogic.USCode.Fiscal.unique_amount
#print axioms IPFSLogic.USCode.Fiscal.within_bounds
#print axioms IPFSLogic.USCode.Fiscal.pair_no_interior
#print axioms IPFSLogic.USCode.Fiscal.through_interior
#print axioms IPFSLogic.USCode.Reading.at_one_position
#print axioms IPFSLogic.USCode.Reading.frame_hierarchy
#print axioms IPFSLogic.USCode.Reading.frame_iff
#print axioms IPFSLogic.USCode.Reading.extend_facts
#print axioms IPFSLogic.USCode.Reading.fact_sound
#print axioms IPFSLogic.USCode.Reading.rule_sound
#print axioms IPFSLogic.USCode.Reading.datalog_iff
#print axioms IPFSLogic.USCode.Reading.no_budget_inference
#print axioms IPFSLogic.USCode.Reading.frame_datalog
#print axioms IPFSLogic.USCode.Reading.needs_interpretation
#print axioms IPFSLogic.USCode.Reading.needs_authoritative_wording
#print axioms IPFSLogic.USCode.Reading.necessary_words
#print axioms IPFSLogic.USCode.Reading.slots
#print axioms IPFSLogic.USCode.Reading.tdfol_frame
#print axioms IPFSLogic.USCode.Reading.tdfol_datalog
#print axioms IPFSLogic.USCode.Reading.temporal_projection
#print axioms IPFSLogic.USCode.Reading.reported_interpretation
#print axioms IPFSLogic.USCode.Reading.same_reading_opposite_funding
#print axioms IPFSLogic.USCode.Reading.no_permission_from_text
#print axioms IPFSLogic.USCode.Workflow.stage_invariant
#print axioms IPFSLogic.USCode.Workflow.evidence_required
#print axioms IPFSLogic.USCode.Workflow.reading_may_stall
#print axioms IPFSLogic.USCode.Workflow.event_successor
#print axioms IPFSLogic.USCode.Workflow.event_view
#print axioms IPFSLogic.USCode.Notice.instantiated
#print axioms IPFSLogic.USCode.Notice.event_correspondence
#print axioms IPFSLogic.USCode.Notice.explicit_negative
#print axioms IPFSLogic.USCode.Notice.frame_addressee
#print axioms IPFSLogic.USCode.Notice.action_deadline
#print axioms IPFSLogic.USCode.Notice.premises_of_query
#print axioms IPFSLogic.USCode.Notice.due_transition
#print axioms IPFSLogic.USCode.Ground.checked
#print axioms IPFSLogic.USCode.Ground.roundtrip_spec
#print axioms IPFSLogic.USCode.Ground.reconstruct
#print axioms IPFSLogic.USCode.Ground.source_withheld
#print axioms IPFSLogic.USCode.Ground.same_input
#print axioms IPFSLogic.USCode.Ground.typed_denotation
#print axioms IPFSLogic.USCode.Ground.source_to_sentence
#print axioms IPFSLogic.USCode.Ground.opaque_separates
#print axioms IPFSLogic.USCode.Ground.faithful
#print axioms IPFSLogic.Propositional.implication
#print axioms IPFSLogic.Propositional.truth_and
#print axioms IPFSLogic.Propositional.truth_or
#print axioms IPFSLogic.Propositional.reflect
#print axioms IPFSLogic.Propositional.exact_embedding
#print axioms IPFSLogic.Propositional.exact_counterexample
#print axioms IPFSLogic.Propositional.preserved_consequence
#print axioms IPFSLogic.Attitudes.belief_frame
#print axioms IPFSLogic.Attitudes.possible_five
#print axioms IPFSLogic.Attitudes.ignorance
#print axioms IPFSLogic.Attitudes.agrees_with_itself
#print axioms IPFSLogic.Attitudes.false_beliefs_are_possible
#print axioms IPFSLogic.Attitudes.persistent_forecast
#print axioms IPFSLogic.Attitudes.one_step_memory
#print axioms IPFSLogic.Attitudes.forgetting
#print axioms IPFSLogic.Attitudes.after_public_evidence
#print axioms IPFSLogic.Attitudes.truthful_update
#print axioms IPFSLogic.Attitudes.observed_by_survivors
#print axioms IPFSLogic.Attitudes.stable_motives
#print axioms IPFSLogic.Attitudes.desire_without_intent
#print axioms IPFSLogic.Agency.own_branch
#print axioms IPFSLogic.Agency.result
#print axioms IPFSLogic.Agency.robust
#print axioms IPFSLogic.Agency.alternatives_required
#print axioms IPFSLogic.Agency.no_automatic_credit
#print axioms IPFSLogic.Agency.feasible_intention
#print axioms IPFSLogic.Agency.unrealized
#print axioms IPFSLogic.Agency.real_difference
#print axioms IPFSLogic.Situation.executable_prefix
#print axioms IPFSLogic.Situation.successor_law
#print axioms IPFSLogic.Situation.across_steps
#print axioms IPFSLogic.Norms.positive_guard
#print axioms IPFSLogic.Norms.requires_absence
#print axioms IPFSLogic.Norms.detach
#print axioms IPFSLogic.Norms.material_trap
#print axioms IPFSLogic.Norms.outranked
#print axioms IPFSLogic.Norms.stronger_suppresses
#print axioms IPFSLogic.Norms.single_winner
#print axioms IPFSLogic.Norms.no_priority_loop
#print axioms IPFSLogic.Norms.secondary_only_on_violation
#print axioms IPFSLogic.Norms.explicit_defeat
#print axioms IPFSLogic.Norms.unknown_is_not_absence
#print axioms IPFSLogic.Norms.defeasible_withdrawal
#print axioms IPFSLogic.Norms.opposite_readings
#print axioms IPFSLogic.FixedPoint.induct
#print axioms IPFSLogic.FixedPoint.coinduct
#print axioms IPFSLogic.FixedPoint.fold_mu
#print axioms IPFSLogic.FixedPoint.unfold_mu
#print axioms IPFSLogic.FixedPoint.unfold_nu
#print axioms IPFSLogic.FixedPoint.fold_nu
#print axioms IPFSLogic.FixedPoint.least_below_greatest
#print axioms IPFSLogic.FixedPoint.finite_witness
#print axioms IPFSLogic.FixedPoint.invariant_on_path
#print axioms IPFSLogic.FixedPoint.all_paths
#print axioms IPFSLogic.FixedPoint.dead_end
#print axioms IPFSLogic.Argumentation.grounded_is_complete
#print axioms IPFSLogic.Argumentation.skeptical
#print axioms IPFSLogic.Argumentation.maximal_cover
#print axioms IPFSLogic.Argumentation.both_choices
#print axioms IPFSLogic.Argumentation.neither_decided
#print axioms IPFSLogic.Argumentation.no_stable_self_attack
#print axioms IPFSLogic.Horn.proof_model
#print axioms IPFSLogic.Horn.sound
#print axioms IPFSLogic.Horn.all_models
#print axioms IPFSLogic.Horn.exact_grounding
#print axioms IPFSLogic.Horn.no_lost_clause
#print axioms IPFSLogic.Horn.from_datalog
#print axioms IPFSLogic.Horn.at_saturation
#print axioms IPFSLogic.Horn.typed_answer
#print axioms IPFSLogic.Horn.bound_exact
#print axioms IPFSLogic.Authority.depth_zero
#print axioms IPFSLogic.Authority.grounded
#print axioms IPFSLogic.Authority.cycles_cannot_originate
#print axioms IPFSLogic.Authority.no_override
#print axioms IPFSLogic.Authority.relax_bound
#print axioms IPFSLogic.Authority.one_hop
#print axioms IPFSLogic.Authority.limited_statement
#print axioms IPFSLogic.Defaults.no_empty_approval
#print axioms IPFSLogic.Defaults.stable_has_facts
#print axioms IPFSLogic.Defaults.antitone
#print axioms IPFSLogic.Defaults.no_strictly_larger_stable_set
#print axioms IPFSLogic.Defaults.no_negative_self_edge
#print axioms IPFSLogic.Defaults.unsupported
#print axioms IPFSLogic.Information.involution
#print axioms IPFSLogic.Information.de_morgan
#print axioms IPFSLogic.Information.pool_least
#print axioms IPFSLogic.Information.no_explosion
#print axioms IPFSLogic.Information.no_excluded_middle
#print axioms IPFSLogic.Description.transitive
#print axioms IPFSLogic.Description.disjoint_subclass
#print axioms IPFSLogic.Description.all_lift
#print axioms IPFSLogic.Description.some_lift
#print axioms IPFSLogic.Description.cardinal_lift
#print axioms IPFSLogic.Description.upper_antitone
#print axioms IPFSLogic.Description.zero_count
#print axioms IPFSLogic.Description.empty_role
#print axioms IPFSLogic.Description.method_range
#print axioms IPFSLogic.Description.hierarchy
#print axioms IPFSLogic.Program.assignment
#print axioms IPFSLogic.Program.seq_box
#print axioms IPFSLogic.Program.seq
#print axioms IPFSLogic.Program.both_choices
#print axioms IPFSLogic.Program.while_invariant
#print axioms IPFSLogic.Program.terminating
#print axioms IPFSLogic.Program.empty_not_progress
#print axioms IPFSLogic.Program.transport
#print axioms IPFSLogic.Program.mismatch
#print axioms IPFSLogic.Resources.residuation
#print axioms IPFSLogic.Resources.additive_choice
#print axioms IPFSLogic.Resources.can_offer_both
#print axioms IPFSLogic.Resources.duplicate_persistent
#print axioms IPFSLogic.Resources.frame_rule
#print axioms IPFSLogic.Resources.local_sequence
#print axioms IPFSLogic.Resources.symmetry
#print axioms IPFSLogic.Resources.read_owned
#print axioms IPFSLogic.Resources.exclusive
#print axioms IPFSLogic.Resources.independent
#print axioms IPFSLogic.Resources.owned_write
#print axioms IPFSLogic.Resources.consume_one
#print axioms IPFSLogic.Resources.no_copy
#print axioms IPFSLogic.Parallel.stability
#print axioms IPFSLogic.Parallel.any_schedule
#print axioms IPFSLogic.Parallel.mutex
#print axioms IPFSLogic.Hyper.representation
#print axioms IPFSLogic.Hyper.compose
#print axioms IPFSLogic.Hyper.lockstep
#print axioms IPFSLogic.Hyper.local_success_is_insufficient
#print axioms IPFSLogic.Sessions.involution
#print axioms IPFSLogic.Sessions.binary_progress
#print axioms IPFSLogic.Sessions.complete_protocol
#print axioms IPFSLogic.Sessions.different_channels
#print axioms IPFSLogic.Provenance.audit
#print axioms IPFSLogic.Provenance.version_exact
#print axioms IPFSLogic.Provenance.no_repeat
#print axioms IPFSLogic.Provenance.no_duplicates
#print axioms IPFSLogic.Provenance.scope_required
#print axioms IPFSLogic.Measure.subevent
#print axioms IPFSLogic.Measure.bounded
#print axioms IPFSLogic.Measure.add_disjoint
#print axioms IPFSLogic.Measure.partition
#print axioms IPFSLogic.Measure.undefined_empty
#print axioms IPFSLogic.Grades.fire_safe
#print axioms IPFSLogic.Grades.alternative
#print axioms IPFSLogic.Grades.duplicates_do_not_boost
#print axioms IPFSLogic.Dependent.newest
#print axioms IPFSLogic.Dependent.substitution
#print axioms IPFSLogic.Dependent.beta
#print axioms IPFSLogic.Dependent.eta
#print axioms IPFSLogic.Dependent.second
#print axioms IPFSLogic.Dependent.certificate_bound
#print axioms IPFSLogic.HigherOrder.every_upward
#print axioms IPFSLogic.HigherOrder.some_upward
#print axioms IPFSLogic.HigherOrder.subject_contravariance
#print axioms IPFSLogic.HigherOrder.leibniz
#print axioms IPFSLogic.HigherOrder.witness_needed
#print axioms IPFSLogic.Finite.exact
#print axioms IPFSLogic.Finite.additive_cancellation
#print axioms IPFSLogic.Finite.different_inputs_rejected
