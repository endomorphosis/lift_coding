import LegalMixedRelationalAstPreservation.Prelude
namespace LegalMixedRelationalAstPreservation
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

def mixedRoleDenote {Object EventFrame TimeFrame : Type}
    (base : Interpretation (MixedEntity Object EventFrame TimeFrame) Unit)
    (atoms : String → List (String × MixedEntity Object EventFrame TimeFrame) → Nat → Prop)
    (roles : List MixedRoleRow) :
    MixedFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop
  | .predicate _ name variables, environment, t =>
      match mixedArguments environment variables with
      | none => False
      | some values => atoms name ((mixedRoles roles name).zip values) t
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


inductive LiteralSort where
  | carrier (sort : CountedSort)
  | text
  deriving DecidableEq

instance : BEq LiteralSort where
  beq left right :=
    match left with
    | .carrier first =>
        match right with
        | .carrier second => first == second
        | .text => false
    | .text =>
        match right with
        | .carrier _ => false
        | .text => true

inductive LiteralOperand where
  | «variable» (v : CountedVariable)
  | literal (nodeId name : String)

inductive LiteralDeclaration where
  | predicate (name : String) (domain : List LiteralSort)
  | literal (name value : String)

inductive LiteralFormula where
  | predicate (nodeId name : String) (operands : List LiteralOperand)
  | equality (nodeId : String) (left right : CountedVariable)
  | negation (nodeId : String) (body : LiteralFormula)
  | conjunction (nodeId : String) (left right : LiteralFormula)
  | disjunction (nodeId : String) (left right : LiteralFormula)
  | implication (nodeId : String) (left right : LiteralFormula)
  | equivalence (nodeId : String) (left right : LiteralFormula)
  | universal (nodeId name : String) (sort : CountedSort) (body : LiteralFormula)
  | existential (nodeId name : String) (sort : CountedSort) (body : LiteralFormula)
  | modal (nodeId extensionId operator : String) (body : LiteralFormula)

abbrev LiteralEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))

def literalDeclarationName : LiteralDeclaration → String
  | .predicate name _ => name
  | .literal name _ => name

def literalFindDeclaration (declarations : List LiteralDeclaration) (name : String) :
    Option LiteralDeclaration :=
  declarations.find? (fun declaration => literalDeclarationName declaration == name)

def literalDeclaredValue (declarations : List LiteralDeclaration) (name : String) : Option String :=
  match literalFindDeclaration declarations name with
  | none => none
  | some declaration =>
      match declaration with
      | .predicate _ _ => none
      | .literal _ value => some value

def literalDeclaredDomain (declarations : List LiteralDeclaration) (name : String) : Option (List LiteralSort) :=
  match literalFindDeclaration declarations name with
  | none => none
  | some declaration =>
      match declaration with
      | .predicate _ domain => some domain
      | .literal _ _ => none

def literalSortValue : LiteralSort → NativeValue
  | .carrier sort => countedAtomicSortValue sort
  | .text => .object [("arguments", .array []), ("kind", .string "atomic"),
      ("name", .string "String"), ("schema_version", .string "syntax-logic-sort/v1")]

def literalOperandTypedValue : LiteralOperand → NativeValue
  | .«variable» v => countedVariableValue v
  | .literal nodeId name => countedNodeValue nodeId "constant" name (literalSortValue .text) [] []

def literalDeclarationTypedValue : LiteralDeclaration → NativeValue
  | .predicate name domain =>
      .object [("domain", .array (domain.map literalSortValue)),
        ("kind", .string "predicate"), ("metadata", .object []),
        ("name", .string name), ("range", countedBoolSortValue),
        ("schema_version", .string "syntax-symbol-declaration/v1")]
  | .literal name value =>
      .object [("domain", .array []), ("kind", .string "constant"),
        ("metadata", .object [("literal", .string value)]), ("name", .string name),
        ("range", literalSortValue .text), ("schema_version", .string "syntax-symbol-declaration/v1")]

def literalTypedNodeValue : LiteralFormula → NativeValue
  | .predicate nodeId name operands =>
      countedNodeValue nodeId "predicate" name countedBoolSortValue
        (operands.map literalOperandTypedValue) []
  | .equality nodeId left right =>
      countedNodeValue nodeId "equality" "" countedBoolSortValue
        [countedVariableValue left, countedVariableValue right] []
  | .negation nodeId body =>
      countedNodeValue nodeId "not" "" countedBoolSortValue [literalTypedNodeValue body] []
  | .conjunction nodeId left right =>
      countedNodeValue nodeId "and" "" countedBoolSortValue
        [literalTypedNodeValue left, literalTypedNodeValue right] []
  | .disjunction nodeId left right =>
      countedNodeValue nodeId "or" "" countedBoolSortValue
        [literalTypedNodeValue left, literalTypedNodeValue right] []
  | .implication nodeId left right =>
      countedNodeValue nodeId "implies" "" countedBoolSortValue
        [literalTypedNodeValue left, literalTypedNodeValue right] []
  | .equivalence nodeId left right =>
      countedNodeValue nodeId "iff" "" countedBoolSortValue
        [literalTypedNodeValue left, literalTypedNodeValue right] []
  | .universal nodeId name sort body =>
      countedNodeValue nodeId "forall" "" countedBoolSortValue
        [literalTypedNodeValue body] [countedBinderValue name sort]
  | .existential nodeId name sort body =>
      countedNodeValue nodeId "exists" "" countedBoolSortValue
        [literalTypedNodeValue body] [countedBinderValue name sort]
  | .modal nodeId extensionId operator body =>
      mixedTypedModalValue nodeId extensionId operator (literalTypedNodeValue body)

def stringLiteralSourceValue (expressionId signatureId contentDigest : String)
    (sorts : List LiteralSort) (declarations : List LiteralDeclaration)
    (roles : List MixedRoleRow) (ast : LiteralFormula) : NativeValue :=
  .object [("argument_roles", mixedRoleRowsValue roles),
    ("typed_expression", .object [
      ("content_digest", .string contentDigest), ("expression_id", .string expressionId),
      ("family", mixedIdentityValue "family" "tdfol"), ("interface", .string "TypedExpression@1"),
      ("metadata", .object []), ("profile", mixedIdentityValue "profile" "tdfol_default"),
      ("root", literalTypedNodeValue ast), ("schema_version", .string "syntax-typed-expression/v1"),
      ("signature", .object [
        ("family", mixedIdentityValue "family" "tdfol"), ("features", .array []),
        ("interface", .string "LogicSignature@1"), ("metadata", .object []),
        ("profile", mixedIdentityValue "profile" "tdfol_default"),
        ("schema_version", .string "syntax-logic-signature/v1"), ("signature_id", .string signatureId),
        ("sorts", .array (countedBoolSortValue :: sorts.map literalSortValue)),
        ("symbols", .array (declarations.map literalDeclarationTypedValue))])])]

def literalOperandRendererValue (declarations : List LiteralDeclaration) : LiteralOperand → NativeValue
  | .«variable» v => mixedRendererVariableValue v.name v.sort
  | .literal _ name =>
      .object [("name", .string name), ("node_type", .string "StringLiteral"),
        ("value", (literalDeclaredValue declarations name).elim .null NativeValue.string)]

def literalRendererNodeValue (declarations : List LiteralDeclaration) : LiteralFormula → NativeValue
  | .predicate _ name operands =>
      .object [("arguments", .array (operands.map (literalOperandRendererValue declarations))),
        ("name", .string name), ("node_type", .string "AtomicFormula")]
  | .equality _ left right =>
      .object [("left", mixedRendererVariableValue left.name left.sort),
        ("node_type", .string "EqualityFormula"),
        ("right", mixedRendererVariableValue right.name right.sort)]
  | .negation _ body =>
      .object [("formula", literalRendererNodeValue declarations body),
        ("node_type", .string "UnaryFormula"), ("operator", .object [("value", .string "¬")])]
  | .conjunction _ left right =>
      mixedRendererBinaryValue "∧" (literalRendererNodeValue declarations left) (literalRendererNodeValue declarations right)
  | .disjunction _ left right =>
      mixedRendererBinaryValue "∨" (literalRendererNodeValue declarations left) (literalRendererNodeValue declarations right)
  | .implication _ left right =>
      mixedRendererBinaryValue "→" (literalRendererNodeValue declarations left) (literalRendererNodeValue declarations right)
  | .equivalence _ left right =>
      mixedRendererBinaryValue "↔" (literalRendererNodeValue declarations left) (literalRendererNodeValue declarations right)
  | .universal _ name sort body =>
      mixedRendererQuantifierValue "∀" name sort (literalRendererNodeValue declarations body)
  | .existential _ name sort body =>
      mixedRendererQuantifierValue "∃" name sort (literalRendererNodeValue declarations body)
  | .modal _ _ operator body =>
      .object [("agent", .null), ("context", .null), ("formula", literalRendererNodeValue declarations body),
        ("node_type", .string "DeonticFormula"), ("operator", .object [("value", .string operator)])]

def stringLiteralRendererValue (declarations : List LiteralDeclaration) (ast : LiteralFormula) : NativeValue :=
  .object [("profile", .string "three-sort-variables-deontic-equality-string-literals/v1"),
    ("root", literalRendererNodeValue declarations ast),
    ("schema", .string "sorted-relational-renderer-ast/v1")]

def literalOperandSort : LiteralOperand → LiteralSort
  | .«variable» v => .carrier v.sort
  | .literal _ _ => .text

def literalOperandClosed (declarations : List LiteralDeclaration)
    (bound : List (CountedSort × String)) : LiteralOperand → Bool
  | .«variable» v => mixedVariableClosed bound v
  | .literal _ name => (literalDeclaredValue declarations name).isSome

def literalClosed (declarations : List LiteralDeclaration) (bound : List (CountedSort × String)) :
    LiteralFormula → Bool
  | .predicate _ name operands =>
      (literalDeclaredDomain declarations name).elim false (fun domain =>
        domain == operands.map literalOperandSort && operands.all (literalOperandClosed declarations bound))
  | .equality _ left right =>
      left.sort == right.sort && mixedVariableClosed bound left && mixedVariableClosed bound right
  | .negation _ body => literalClosed declarations bound body
  | .conjunction _ left right =>
      literalClosed declarations bound left && literalClosed declarations bound right
  | .disjunction _ left right =>
      literalClosed declarations bound left && literalClosed declarations bound right
  | .implication _ left right =>
      literalClosed declarations bound left && literalClosed declarations bound right
  | .equivalence _ left right =>
      literalClosed declarations bound left && literalClosed declarations bound right
  | .universal _ name sort body =>
      !(bound.map Prod.snd).contains name && literalClosed declarations ((sort, name) :: bound) body
  | .existential _ name sort body =>
      !(bound.map Prod.snd).contains name && literalClosed declarations ((sort, name) :: bound) body
  | .modal _ _ operator body =>
      (mixedModalKey operator).isSome && literalClosed declarations bound body

def literalFormulaBinders : LiteralFormula → List String
  | .predicate _ _ _ | .equality _ _ _ => []
  | .negation _ body | .modal _ _ _ body => literalFormulaBinders body
  | .conjunction _ left right | .disjunction _ left right
  | .implication _ left right | .equivalence _ left right =>
      literalFormulaBinders left ++ literalFormulaBinders right
  | .universal _ name _ body | .existential _ name _ body =>
      name :: literalFormulaBinders body

def literalFormulaSymbols : LiteralFormula → List String
  | .predicate _ name operands =>
      name :: operands.filterMap (fun
        | .«variable» _ => none
        | .literal _ literalName => some literalName)
  | .equality _ _ _ => []
  | .negation _ body | .modal _ _ _ body
  | .universal _ _ _ body | .existential _ _ _ body => literalFormulaSymbols body
  | .conjunction _ left right | .disjunction _ left right
  | .implication _ left right | .equivalence _ left right =>
      literalFormulaSymbols left ++ literalFormulaSymbols right

def literalValueWellFormed (value : String) : Bool :=
  decide (0 < value.utf8ByteSize ∧ value.utf8ByteSize ≤ 512) &&
  value.toUTF8.data.toList.all (fun byte => decide (32 ≤ byte.toNat) || byte == 9 || byte == 10 || byte == 13)

def stringLiteralWellFormed (sorts : List LiteralSort) (declarations : List LiteralDeclaration)
    (roles : List MixedRoleRow) (ast : LiteralFormula) : Bool :=
  let names := declarations.map literalDeclarationName
  let binders := literalFormulaBinders ast
  let used := literalFormulaSymbols ast
  let predicateCount := declarations.countP (fun | .predicate _ _ => true | .literal _ _ => false)
  decide (sorts.length = 4) && sorts.contains (.carrier .object) &&
  sorts.contains (.carrier .event) && sorts.contains (.carrier .time) && sorts.contains .text &&
  decide (0 < declarations.length ∧ declarations.length ≤ 64) &&
  decide (names.eraseDups.length = names.length) &&
  declarations.any (fun | .literal _ _ => true | .predicate _ _ => false) &&
  decide (roles.length = predicateCount) &&
  decide ((roles.map MixedRoleRow.name).eraseDups.length = roles.length) &&
  declarations.all (fun
    | .predicate name domain =>
        let labels := mixedRoles roles name
        decide (1 ≤ domain.length ∧ domain.length ≤ 8) &&
        decide (labels.length = domain.length) && decide (labels.eraseDups.length = domain.length)
    | .literal _ value => literalValueWellFormed value) &&
  !binders.isEmpty && decide (binders.eraseDups.length = binders.length) &&
  binders.all (fun name => !names.contains name) && names.all (fun name => used.contains name) &&
  literalClosed declarations [] ast

def literalOperandDenote {Object EventFrame TimeFrame : Type}
    (declarations : List LiteralDeclaration) (environment : CountedEnvironment Object EventFrame TimeFrame) :
    LiteralOperand → Option (LiteralEntity Object EventFrame TimeFrame)
  | .«variable» v =>
      match mixedArgumentValue environment v with
      | none => none
      | some entity =>
          match entity with
          | .inl _ => none
          | .inr value => some (.inr value)
  | .literal _ name => (literalDeclaredValue declarations name).map Sum.inl

def literalOperandsDenote {Object EventFrame TimeFrame : Type}
    (declarations : List LiteralDeclaration) (environment : CountedEnvironment Object EventFrame TimeFrame) :
    List LiteralOperand → Option (List (LiteralEntity Object EventFrame TimeFrame))
  | [] => some []
  | operand :: rest => do
      let value ← literalOperandDenote declarations environment operand
      let values ← literalOperandsDenote declarations environment rest
      pure (value :: values)

def literalDenoteWith {Object EventFrame TimeFrame : Type}
    (base : Interpretation (LiteralEntity Object EventFrame TimeFrame) Unit)
    (atom : String → List (LiteralEntity Object EventFrame TimeFrame) → Nat → Prop)
    (declarations : List LiteralDeclaration) :
    LiteralFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop
  | .predicate _ name operands, environment, t =>
      match literalOperandsDenote declarations environment operands with
      | none => False
      | some values => atom name values t
  | .equality _ left right, environment, _ => mixedEqualityDenote environment left right
  | .negation _ body, environment, t => ¬ literalDenoteWith base atom declarations body environment t
  | .conjunction _ left right, environment, t =>
      literalDenoteWith base atom declarations left environment t ∧ literalDenoteWith base atom declarations right environment t
  | .disjunction _ left right, environment, t =>
      literalDenoteWith base atom declarations left environment t ∨ literalDenoteWith base atom declarations right environment t
  | .implication _ left right, environment, t =>
      literalDenoteWith base atom declarations left environment t → literalDenoteWith base atom declarations right environment t
  | .equivalence _ left right, environment, t =>
      literalDenoteWith base atom declarations left environment t ↔ literalDenoteWith base atom declarations right environment t
  | .universal _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∀ entity : Object, literalDenoteWith base atom declarations body (updateCountedObject environment name entity) t)
        (∀ frame : EventFrame, literalDenoteWith base atom declarations body (updateCountedEvent environment name frame) t)
        (∀ instant : TimeFrame, literalDenoteWith base atom declarations body (updateCountedTime environment name instant) t)
  | .existential _ name sort body, environment, t =>
      CountedSort.casesOn sort
        (∃ entity : Object, literalDenoteWith base atom declarations body (updateCountedObject environment name entity) t)
        (∃ frame : EventFrame, literalDenoteWith base atom declarations body (updateCountedEvent environment name frame) t)
        (∃ instant : TimeFrame, literalDenoteWith base atom declarations body (updateCountedTime environment name instant) t)
  | .modal _ _ operator body, environment, t =>
      match mixedModalKey operator with
      | none => False
      | some key => base.modal key [] none (fun u => literalDenoteWith base atom declarations body environment u) t

def stringLiteralDenote {Object EventFrame TimeFrame : Type}
    (i : Interpretation (LiteralEntity Object EventFrame TimeFrame) Unit)
    (declarations : List LiteralDeclaration) :
    LiteralFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop :=
  literalDenoteWith i i.atom declarations

def stringLiteralRoleInterpretation {Object EventFrame TimeFrame : Type}
    (base : Interpretation (LiteralEntity Object EventFrame TimeFrame) Unit)
    (atoms : String → List (String × LiteralEntity Object EventFrame TimeFrame) → Nat → Prop)
    (roles : List MixedRoleRow) : Interpretation (LiteralEntity Object EventFrame TimeFrame) Unit :=
  { base with atom := fun name values t => atoms name ((mixedRoles roles name).zip values) t }

def stringLiteralRoleDenote {Object EventFrame TimeFrame : Type}
    (base : Interpretation (LiteralEntity Object EventFrame TimeFrame) Unit)
    (atoms : String → List (String × LiteralEntity Object EventFrame TimeFrame) → Nat → Prop)
    (declarations : List LiteralDeclaration) (roles : List MixedRoleRow) :
    LiteralFormula → CountedEnvironment Object EventFrame TimeFrame → Nat → Prop :=
  literalDenoteWith base (fun name values t => atoms name ((mixedRoles roles name).zip values) t) declarations

end LegalMixedRelationalAstPreservation
