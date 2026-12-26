namespace LegalMixedRelationalAstPreservation
set_option autoImplicit false
structure Interpretation (Entity Agent : Type) where
  agent : String → Agent
  cognitive : String → Agent → (Nat → Prop) → Nat → Prop
  constant : String → Entity
  function : String → List Entity → Entity
  atom : String → List Entity → Nat → Prop
  modal : String → List Entity → Option String → (Nat → Prop) → Nat → Prop
  frame : Entity → String → Entity → Prop
  frameScalar : Entity → String → Entity
  member : Entity → Entity → Prop
  subclass : Entity → Entity → Prop

def nextTime (p : Nat → Prop) (t : Nat) : Prop := p (t + 1)
def alwaysTime (p : Nat → Prop) (t : Nat) : Prop := ∀ u, t ≤ u → p u
def eventuallyTime (p : Nat → Prop) (t : Nat) : Prop := ∃ u, t ≤ u ∧ p u
def untilTime (p q : Nat → Prop) (t : Nat) : Prop :=
  ∃ u, t ≤ u ∧ q u ∧ ∀ v, t ≤ v → v < u → p v
def sinceTime (p q : Nat → Prop) (t : Nat) : Prop :=
  ∃ u, u ≤ t ∧ q u ∧ ∀ v, u < v → v ≤ t → p v
def weakUntilTime (p q : Nat → Prop) (t : Nat) : Prop := untilTime p q t ∨ alwaysTime p t
def releaseTime (p q : Nat → Prop) (t : Nat) : Prop := ¬ untilTime (fun u => ¬ p u) (fun u => ¬ q u) t

set_option autoImplicit false

inductive NativeValue where
  | null
  | string (value : String)
  | array (values : List NativeValue)
  | object (fields : List (String × NativeValue))

inductive UnaryFOL where
  | predicate (name variableName : String)
  | negation (body : UnaryFOL)
  | conjunction (left right : UnaryFOL)
  | disjunction (left right : UnaryFOL)
  | implication (left right : UnaryFOL)
  | equivalence (left right : UnaryFOL)
  | universal (variableName : String) (body : UnaryFOL)

def enumValue (name value : String) : NativeValue :=
  .object [("enum", .string name), ("value", .string value)]

def variableValue (name : String) : NativeValue :=
  .object [("name", .string name), ("node_type", .string "Variable"), ("sort", .null)]

def binaryValue (operator : String) (left right : NativeValue) : NativeValue :=
  .object [("left", left), ("node_type", .string "BinaryFormula"),
    ("operator", enumValue "LogicOperator" operator), ("right", right)]

def toNativeValue : UnaryFOL → NativeValue
  | .predicate name variableName =>
      .object [("arguments", .array [variableValue variableName]), ("name", .string name),
        ("node_type", .string "Predicate")]
  | .negation body => .object [("formula", toNativeValue body),
      ("node_type", .string "UnaryFormula"), ("operator", enumValue "LogicOperator" "¬")]
  | .conjunction left right => binaryValue "∧" (toNativeValue left) (toNativeValue right)
  | .disjunction left right => binaryValue "∨" (toNativeValue left) (toNativeValue right)
  | .implication left right => binaryValue "→" (toNativeValue left) (toNativeValue right)
  | .equivalence left right => binaryValue "↔" (toNativeValue left) (toNativeValue right)
  | .universal variableName body => .object [("formula", toNativeValue body),
      ("node_type", .string "QuantifiedFormula"), ("quantifier", enumValue "Quantifier" "∀"),
      ("variable", variableValue variableName)]

def closed (bound : List String) : UnaryFOL → Bool
  | .predicate _ variableName => bound.contains variableName
  | .negation body => closed bound body
  | .conjunction left right => closed bound left && closed bound right
  | .disjunction left right => closed bound left && closed bound right
  | .implication left right => closed bound left && closed bound right
  | .equivalence left right => closed bound left && closed bound right
  | .universal variableName body => closed (variableName :: bound) body

def emptyEnvironment {Entity : Type} : String → Option Entity := fun _ => none

def updateEnvironment {Entity : Type} (environment : String → Option Entity)
    (name : String) (entity : Entity) : String → Option Entity :=
  fun queried => if queried = name then some entity else environment queried

def denote {Entity Agent : Type} (i : Interpretation Entity Agent) :
    UnaryFOL → (String → Option Entity) → Nat → Prop
  | .predicate name variableName, environment, t =>
      match environment variableName with
      | none => False
      | some entity => i.atom name [entity] t
  | .negation body, environment, t => ¬ denote i body environment t
  | .conjunction left right, environment, t =>
      denote i left environment t ∧ denote i right environment t
  | .disjunction left right, environment, t =>
      denote i left environment t ∨ denote i right environment t
  | .implication left right, environment, t =>
      denote i left environment t → denote i right environment t
  | .equivalence left right, environment, t =>
      denote i left environment t ↔ denote i right environment t
  | .universal variableName body, environment, t =>
      ∀ entity : Entity, denote i body (updateEnvironment environment variableName entity) t
inductive CountedSort where
  | object
  | event
  | time
  deriving BEq, DecidableEq

structure CountedVariable where
  nodeId : String
  name : String
  sort : CountedSort

def countedSortName : CountedSort → String
  | .object => "Object"
  | .event => "EventFrame"
  | .time => "TimeFrame"

def countedAtomicSortValue (sort : CountedSort) : NativeValue :=
  .object [("arguments", .array []), ("kind", .string "atomic"),
    ("name", .string (countedSortName sort)),
    ("schema_version", .string "syntax-logic-sort/v1")]

def countedBoolSortValue : NativeValue :=
  .object [("arguments", .array []), ("kind", .string "bool"),
    ("name", .string "Bool"), ("schema_version", .string "syntax-logic-sort/v1")]

def countedBinderValue (name : String) (sort : CountedSort) : NativeValue :=
  .object [("name", .string name), ("schema_version", .string "syntax-binder/v1"),
    ("sort", countedAtomicSortValue sort)]

def countedNodeValue (nodeId kind symbol : String) (sort : NativeValue)
    (arguments binders : List NativeValue) : NativeValue :=
  .object [("arguments", .array arguments), ("binders", .array binders),
    ("kind", .string kind), ("metadata", .object []), ("node_id", .string nodeId),
    ("schema_version", .string "syntax-logic-node/v1"),
    ("sort", sort), ("symbol", .string symbol)]

def countedVariableValue (boundVariable : CountedVariable) : NativeValue :=
  countedNodeValue boundVariable.nodeId "variable" boundVariable.name
    (countedAtomicSortValue boundVariable.sort) [] []

structure CountedEnvironment (Object EventFrame TimeFrame : Type) where
  objects : String → Option Object
  events : String → Option EventFrame
  times : String → Option TimeFrame

def emptyCountedEnvironment {Object EventFrame TimeFrame : Type} :
    CountedEnvironment Object EventFrame TimeFrame :=
  ⟨fun _ => none, fun _ => none, fun _ => none⟩

def countedObjectValue {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame)
    (boundVariable : CountedVariable) : Option Object :=
  CountedSort.casesOn boundVariable.sort (environment.objects boundVariable.name) none none

def countedEventValue {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame)
    (boundVariable : CountedVariable) : Option EventFrame :=
  CountedSort.casesOn boundVariable.sort none (environment.events boundVariable.name) none

def countedTimeValue {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame)
    (boundVariable : CountedVariable) : Option TimeFrame :=
  CountedSort.casesOn boundVariable.sort none none (environment.times boundVariable.name)

def updateCountedObject {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame) (name : String)
    (entity : Object) : CountedEnvironment Object EventFrame TimeFrame :=
  { environment with objects := fun queried =>
      if queried = name then .some entity else environment.objects queried }
def updateCountedEvent {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame) (name : String)
    (frame : EventFrame) : CountedEnvironment Object EventFrame TimeFrame :=
  { environment with events := fun queried =>
      if queried = name then .some frame else environment.events queried }
def updateCountedTime {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame) (name : String)
    (instant : TimeFrame) : CountedEnvironment Object EventFrame TimeFrame :=
  { environment with times := fun queried =>
      if queried = name then .some instant else environment.times queried }



abbrev MixedEntity (Object EventFrame TimeFrame : Type) :=
  Sum Unit (Sum Object (Sum EventFrame TimeFrame))

structure MixedPredicate where
  name : String
  domain : List CountedSort

structure MixedRoleRow where
  name : String
  roles : List String

inductive MixedFormula where
  | predicate (nodeId name : String) (variables : List CountedVariable)
  | equality (nodeId : String) (left right : CountedVariable)
  | negation (nodeId : String) (body : MixedFormula)
  | conjunction (nodeId : String) (left right : MixedFormula)
  | disjunction (nodeId : String) (left right : MixedFormula)
  | implication (nodeId : String) (left right : MixedFormula)
  | equivalence (nodeId : String) (left right : MixedFormula)
  | universal (nodeId name : String) (sort : CountedSort) (body : MixedFormula)
  | existential (nodeId name : String) (sort : CountedSort) (body : MixedFormula)
  | modal (nodeId extensionId operator : String) (body : MixedFormula)

def mixedIdentityValue (space value : String) : NativeValue :=
  .object [("interface", .string "LogicIdentityNamespaces@1"),
    ("namespace", .string space), ("schema_version", .string "logic-identity-namespaces/v1"),
    ("value", .string value), ("version", .string "1.0.0")]

def mixedModalKind (operator : String) : String :=
  if operator = "O" then "obligation" else
  if operator = "P" then "permission" else
  if operator = "F" then "forbidden" else "unsupported"

def mixedModalFeature (operator : String) : String :=
  if operator = "O" then "legacy.obligation" else
  if operator = "P" then "legacy.permission" else
  if operator = "F" then "legacy.forbidden" else "unsupported"

def mixedModalKey (operator : String) : Option String :=
  if operator = "O" then some "deontic:O" else
  if operator = "P" then some "deontic:P" else
  if operator = "F" then some "deontic:F" else none

def mixedTypedModalValue (nodeId extensionId operator : String)
    (child : NativeValue) : NativeValue :=
  .object [("arguments", .array []), ("binders", .array []),
    ("extension", .object [
      ("children", .array [child]), ("family", mixedIdentityValue "family" "tdfol"),
      ("features", .array [.string "legacy.classic_letter", .string (mixedModalFeature operator)]),
      ("interface", .string "LogicExtensionNode@1"), ("metadata", .object []),
      ("node_id", .string extensionId),
      ("payload", .object [("kind", .string (mixedModalKind operator)),
        ("letter", .string operator), ("resolution", .string "deontic"),
        ("schema_version", .string "legacy.deontic/v1")]),
      ("payload_schema", .string "legacy.deontic/v1"),
      ("profile", mixedIdentityValue "profile" "tdfol_default"),
      ("schema_version", .string "syntax-logic-extension-node/v1")]),
    ("kind", .string "extension"), ("metadata", .object []),
    ("node_id", .string nodeId), ("schema_version", .string "syntax-logic-node/v1"),
    ("sort", countedBoolSortValue), ("symbol", .string "")]

def mixedToTypedNodeValue : MixedFormula → NativeValue
  | .predicate nodeId name variables =>
      countedNodeValue nodeId "predicate" name countedBoolSortValue
        (variables.map countedVariableValue) []
  | .equality nodeId left right =>
      countedNodeValue nodeId "equality" "" countedBoolSortValue
        [countedVariableValue left, countedVariableValue right] []
  | .negation nodeId body =>
      countedNodeValue nodeId "not" "" countedBoolSortValue [mixedToTypedNodeValue body] []
  | .conjunction nodeId left right =>
      countedNodeValue nodeId "and" "" countedBoolSortValue
        [mixedToTypedNodeValue left, mixedToTypedNodeValue right] []
  | .disjunction nodeId left right =>
      countedNodeValue nodeId "or" "" countedBoolSortValue
        [mixedToTypedNodeValue left, mixedToTypedNodeValue right] []
  | .implication nodeId left right =>
      countedNodeValue nodeId "implies" "" countedBoolSortValue
        [mixedToTypedNodeValue left, mixedToTypedNodeValue right] []
  | .equivalence nodeId left right =>
      countedNodeValue nodeId "iff" "" countedBoolSortValue
        [mixedToTypedNodeValue left, mixedToTypedNodeValue right] []
  | .universal nodeId name sort body =>
      countedNodeValue nodeId "forall" "" countedBoolSortValue
        [mixedToTypedNodeValue body] [countedBinderValue name sort]
  | .existential nodeId name sort body =>
      countedNodeValue nodeId "exists" "" countedBoolSortValue
        [mixedToTypedNodeValue body] [countedBinderValue name sort]
  | .modal nodeId extensionId operator body =>
      mixedTypedModalValue nodeId extensionId operator (mixedToTypedNodeValue body)

def mixedPredicateValue (declaration : MixedPredicate) : NativeValue :=
  .object [("domain", .array (declaration.domain.map countedAtomicSortValue)),
    ("kind", .string "predicate"), ("metadata", .object []),
    ("name", .string declaration.name), ("range", countedBoolSortValue),
    ("schema_version", .string "syntax-symbol-declaration/v1")]

def mixedSignatureValue (signatureId : String) (sorts : List CountedSort)
    (predicates : List MixedPredicate) : NativeValue :=
  .object [("family", mixedIdentityValue "family" "tdfol"), ("features", .array []),
    ("interface", .string "LogicSignature@1"), ("metadata", .object []),
    ("profile", mixedIdentityValue "profile" "tdfol_default"),
    ("schema_version", .string "syntax-logic-signature/v1"),
    ("signature_id", .string signatureId),
    ("sorts", .array (countedBoolSortValue :: sorts.map countedAtomicSortValue)),
    ("symbols", .array (predicates.map mixedPredicateValue))]

def mixedRoleRowsValue (roles : List MixedRoleRow) : NativeValue :=
  .array (roles.map fun row => .object [
    ("roles", .array (row.roles.map NativeValue.string)), ("symbol", .string row.name)])

def mixedTypedExpressionValue (expressionId signatureId contentDigest : String)
    (sorts : List CountedSort) (predicates : List MixedPredicate) (ast : MixedFormula) : NativeValue :=
  .object [("content_digest", .string contentDigest), ("expression_id", .string expressionId),
    ("family", mixedIdentityValue "family" "tdfol"), ("interface", .string "TypedExpression@1"),
    ("metadata", .object []), ("profile", mixedIdentityValue "profile" "tdfol_default"),
    ("root", mixedToTypedNodeValue ast), ("schema_version", .string "syntax-typed-expression/v1"),
    ("signature", mixedSignatureValue signatureId sorts predicates)]

def mixedSourceValue (expressionId signatureId contentDigest : String)
    (sorts : List CountedSort) (predicates : List MixedPredicate)
    (roles : List MixedRoleRow) (ast : MixedFormula) : NativeValue :=
  .object [("argument_roles", mixedRoleRowsValue roles),
    ("typed_expression", mixedTypedExpressionValue expressionId signatureId contentDigest sorts predicates ast)]

def mixedRendererVariableValue (name : String) (sort : CountedSort) : NativeValue :=
  .object [("name", .string name), ("node_type", .string "Variable"),
    ("sort", .string (countedSortName sort))]

def mixedRendererBinaryValue (operator : String) (left right : NativeValue) : NativeValue :=
  .object [("left", left), ("node_type", .string "BinaryFormula"),
    ("operator", .object [("value", .string operator)]), ("right", right)]

def mixedRendererQuantifierValue (operator name : String) (sort : CountedSort)
    (body : NativeValue) : NativeValue :=
  .object [("formula", body), ("node_type", .string "QuantifiedFormula"),
    ("quantifier", .object [("value", .string operator)]),
    ("variable", mixedRendererVariableValue name sort)]

def mixedToRendererNodeValue : MixedFormula → NativeValue
  | .predicate _ name variables => .object [
      ("arguments", .array (variables.map fun boundVariable => mixedRendererVariableValue boundVariable.name boundVariable.sort)),
      ("name", .string name), ("node_type", .string "AtomicFormula")]
  | .equality _ left right => .object [
      ("left", mixedRendererVariableValue left.name left.sort),
      ("node_type", .string "EqualityFormula"),
      ("right", mixedRendererVariableValue right.name right.sort)]
  | .negation _ body => .object [("formula", mixedToRendererNodeValue body),
      ("node_type", .string "UnaryFormula"), ("operator", .object [("value", .string "¬")])]
  | .conjunction _ left right => mixedRendererBinaryValue "∧" (mixedToRendererNodeValue left) (mixedToRendererNodeValue right)
  | .disjunction _ left right => mixedRendererBinaryValue "∨" (mixedToRendererNodeValue left) (mixedToRendererNodeValue right)
  | .implication _ left right => mixedRendererBinaryValue "→" (mixedToRendererNodeValue left) (mixedToRendererNodeValue right)
  | .equivalence _ left right => mixedRendererBinaryValue "↔" (mixedToRendererNodeValue left) (mixedToRendererNodeValue right)
  | .universal _ name sort body => mixedRendererQuantifierValue "∀" name sort (mixedToRendererNodeValue body)
  | .existential _ name sort body => mixedRendererQuantifierValue "∃" name sort (mixedToRendererNodeValue body)
  | .modal _ _ operator body => .object [("agent", .null), ("context", .null),
      ("formula", mixedToRendererNodeValue body), ("node_type", .string "DeonticFormula"),
      ("operator", .object [("value", .string operator)])]

def mixedRendererValue (ast : MixedFormula) : NativeValue :=
  .object [("profile", .string "three-sort-variables-deontic-equality/v1"),
    ("root", mixedToRendererNodeValue ast),
    ("schema", .string "sorted-relational-renderer-ast/v1")]

def mixedDomain (predicates : List MixedPredicate) (name : String) : Option (List CountedSort) :=
  match predicates with
  | [] => none
  | declaration :: rest => if declaration.name = name then some declaration.domain else mixedDomain rest name

def mixedRoles (roles : List MixedRoleRow) (name : String) : List String :=
  match roles with
  | [] => []
  | row :: rest => if row.name = name then row.roles else mixedRoles rest name

def mixedVariableClosed (bound : List (CountedSort × String)) (boundVariable : CountedVariable) : Bool :=
  bound.contains (boundVariable.sort, boundVariable.name)

def mixedClosed (predicates : List MixedPredicate) (roles : List MixedRoleRow)
    (bound : List (CountedSort × String)) : MixedFormula → Bool
  | .predicate _ name variables =>
      match mixedDomain predicates name with
      | none => false
      | some domain => domain == variables.map CountedVariable.sort &&
          variables.all (mixedVariableClosed bound) &&
          decide ((mixedRoles roles name).length = variables.length)
  | .equality _ left right => left.sort == right.sort &&
      mixedVariableClosed bound left && mixedVariableClosed bound right
  | .negation _ body => mixedClosed predicates roles bound body
  | .conjunction _ left right => mixedClosed predicates roles bound left && mixedClosed predicates roles bound right
  | .disjunction _ left right => mixedClosed predicates roles bound left && mixedClosed predicates roles bound right
  | .implication _ left right => mixedClosed predicates roles bound left && mixedClosed predicates roles bound right
  | .equivalence _ left right => mixedClosed predicates roles bound left && mixedClosed predicates roles bound right
  | .universal _ name sort body => !(bound.map Prod.snd).contains name &&
      mixedClosed predicates roles ((sort, name) :: bound) body
  | .existential _ name sort body => !(bound.map Prod.snd).contains name &&
      mixedClosed predicates roles ((sort, name) :: bound) body
  | .modal _ _ operator body => (mixedModalKey operator).isSome && mixedClosed predicates roles bound body

def mixedWellFormed (sorts : List CountedSort) (predicates : List MixedPredicate)
    (roles : List MixedRoleRow) (ast : MixedFormula) : Bool :=
  decide (sorts.length = 3) && sorts.contains .object && sorts.contains .event && sorts.contains .time &&
  !(predicates.isEmpty) &&
  decide ((predicates.map MixedPredicate.name).eraseDups.length = predicates.length) &&
  decide (roles.length = predicates.length) &&
  decide ((roles.map MixedRoleRow.name).eraseDups.length = roles.length) &&
  predicates.all (fun declaration =>
    decide (1 ≤ declaration.domain.length ∧ declaration.domain.length ≤ 8) &&
    decide ((mixedRoles roles declaration.name).length = declaration.domain.length) &&
    decide ((mixedRoles roles declaration.name).eraseDups.length = declaration.domain.length)) &&
  mixedClosed predicates roles [] ast

def mixedArgumentValue {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame)
    (boundVariable : CountedVariable) : Option (MixedEntity Object EventFrame TimeFrame) :=
  CountedSort.casesOn boundVariable.sort
    (Option.casesOn (countedObjectValue environment boundVariable) none
      (fun value => some (Sum.inr (Sum.inl value))))
    (Option.casesOn (countedEventValue environment boundVariable) none
      (fun value => some (Sum.inr (Sum.inr (Sum.inl value)))))
    (Option.casesOn (countedTimeValue environment boundVariable) none
      (fun value => some (Sum.inr (Sum.inr (Sum.inr value)))))

def mixedArguments {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame) :
    List CountedVariable → Option (List (MixedEntity Object EventFrame TimeFrame))
  | [] => some []
  | boundVariable :: rest => do
      let value ← mixedArgumentValue environment boundVariable
      let values ← mixedArguments environment rest
      pure (value :: values)

def mixedEqualityDenote {Object EventFrame TimeFrame : Type}
    (environment : CountedEnvironment Object EventFrame TimeFrame)
    (left right : CountedVariable) : Prop :=
  CountedSort.casesOn left.sort
    (Option.casesOn (countedObjectValue environment left) False (fun l =>
      Option.casesOn (countedObjectValue environment right) False (fun r => l = r)))
    (Option.casesOn (countedEventValue environment left) False (fun l =>
      Option.casesOn (countedEventValue environment right) False (fun r => l = r)))
    (Option.casesOn (countedTimeValue environment left) False (fun l =>
      Option.casesOn (countedTimeValue environment right) False (fun r => l = r)))

def mixedDenote {Object EventFrame TimeFrame : Type}
    (i : Interpretation (MixedEntity Object EventFrame TimeFrame) Unit) :
    MixedFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop
  | .predicate _ name variables, environment, t =>
      match mixedArguments environment variables with
      | none => False
      | some values => i.atom name values t
  | .equality _ left right, environment, _ => mixedEqualityDenote environment left right
  | .negation _ body, environment, t => ¬ mixedDenote i body environment t
  | .conjunction _ left right, environment, t => mixedDenote i left environment t ∧ mixedDenote i right environment t
  | .disjunction _ left right, environment, t => mixedDenote i left environment t ∨ mixedDenote i right environment t
  | .implication _ left right, environment, t => mixedDenote i left environment t → mixedDenote i right environment t
  | .equivalence _ left right, environment, t => mixedDenote i left environment t ↔ mixedDenote i right environment t
  | .universal _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∀ entity : Object, mixedDenote i body (updateCountedObject environment name entity) t)
        (∀ frame : EventFrame, mixedDenote i body (updateCountedEvent environment name frame) t)
        (∀ instant : TimeFrame, mixedDenote i body (updateCountedTime environment name instant) t)
  | .existential _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∃ entity : Object, mixedDenote i body (updateCountedObject environment name entity) t)
        (∃ frame : EventFrame, mixedDenote i body (updateCountedEvent environment name frame) t)
        (∃ instant : TimeFrame, mixedDenote i body (updateCountedTime environment name instant) t)
  | .modal _ _ operator body, environment, t =>
      match mixedModalKey operator with
      | none => False
      | some key => i.modal key [] none (fun u => mixedDenote i body environment u) t

def mixedRoleInterpretation {Object EventFrame TimeFrame : Type}
    (base : Interpretation (MixedEntity Object EventFrame TimeFrame) Unit)
    (atoms : String → List (String × MixedEntity Object EventFrame TimeFrame) → Nat → Prop)
    (roles : List MixedRoleRow) : Interpretation (MixedEntity Object EventFrame TimeFrame) Unit :=
  { base with atom := fun name values t => atoms name ((mixedRoles roles name).zip values) t }

def mixedSourceRolePairs {Entity : Type} (labels : List String) (values : List Entity) :
    Option (List (String × Entity)) :=
  match labels with
  | [] =>
      match values with
      | [] => some []
      | _ :: _ => none
  | label :: rest =>
      match values with
      | [] => none
      | value :: remaining => (mixedSourceRolePairs rest remaining).map ((label, value) :: ·)
termination_by structural labels

def mixedSourceRoleAtom {Entity : Type}
    (atoms : String → List (String × Entity) → Nat → Prop)
    (roles : List MixedRoleRow) (name : String) (arguments : Option (List Entity)) (t : Nat) : Prop :=
  Option.casesOn (roles.find? (fun row => row.name == name)) False (fun row =>
    Option.casesOn arguments False (fun values =>
      Option.casesOn (mixedSourceRolePairs row.roles values) False (fun pairs =>
        atoms name pairs t)))

def mixedRoleDenote {Object EventFrame TimeFrame : Type}
    (base : Interpretation (MixedEntity Object EventFrame TimeFrame) Unit)
    (atoms : String → List (String × MixedEntity Object EventFrame TimeFrame) → Nat → Prop)
    (roles : List MixedRoleRow) :
    MixedFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop
  | .predicate _ name variables, environment, t =>
      -- Read the source role row independently of the lowering adapter.
      mixedSourceRoleAtom atoms roles name (mixedArguments environment variables) t
  | .equality _ left right, environment, _ => mixedEqualityDenote environment left right
  | .negation _ body, environment, t => ¬ mixedRoleDenote base atoms roles body environment t
  | .conjunction _ left right, environment, t => mixedRoleDenote base atoms roles left environment t ∧ mixedRoleDenote base atoms roles right environment t
  | .disjunction _ left right, environment, t => mixedRoleDenote base atoms roles left environment t ∨ mixedRoleDenote base atoms roles right environment t
  | .implication _ left right, environment, t => mixedRoleDenote base atoms roles left environment t → mixedRoleDenote base atoms roles right environment t
  | .equivalence _ left right, environment, t => mixedRoleDenote base atoms roles left environment t ↔ mixedRoleDenote base atoms roles right environment t
  | .universal _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∀ entity : Object, mixedRoleDenote base atoms roles body (updateCountedObject environment name entity) t)
        (∀ frame : EventFrame, mixedRoleDenote base atoms roles body (updateCountedEvent environment name frame) t)
        (∀ instant : TimeFrame, mixedRoleDenote base atoms roles body (updateCountedTime environment name instant) t)
  | .existential _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∃ entity : Object, mixedRoleDenote base atoms roles body (updateCountedObject environment name entity) t)
        (∃ frame : EventFrame, mixedRoleDenote base atoms roles body (updateCountedEvent environment name frame) t)
        (∃ instant : TimeFrame, mixedRoleDenote base atoms roles body (updateCountedTime environment name instant) t)
  | .modal _ _ operator body, environment, t =>
      match mixedModalKey operator with
      | none => False
      | some key => base.modal key [] none (fun u => mixedRoleDenote base atoms roles body environment u) t

end LegalMixedRelationalAstPreservation
