class_name StateMachine
extends Node

@export var debug := false
@export var initial_state: State

@export_placeholder("parentStateMachine") var TAG: String

var entity: Node

var previous_state: State = null
var current_state: State = null
var states: Dictionary = {}

var current_state_name: StringName

signal transitioned(old_state: State, new_state: State)


func init(_entity: Node) -> void:
	entity = _entity

	if TAG.is_empty():
		TAG = get_parent().name + "StateMachine"

	CLogger.l(TAG, "Init")

	for child in get_children():
		if child is State:
			var schild := child as State

			schild.entity = entity
			schild.fsm = self

			schild.init()
			states[child.sname] = schild

	if debug: CLogger.d(TAG, "Initialized with " + str(states.size()) + " states")
	change_state(null, initial_state)

func _process(delta: float) -> void:
	if current_state:
		var new_state = current_state.update(delta)
		if new_state: change_state(current_state, new_state)

func _physics_process(delta: float) -> void:
	if current_state:
		var new_state = current_state.physics_update(delta)
		if new_state: change_state(current_state, new_state)

func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		var new_state = current_state.input_update(event)
		if new_state: change_state(current_state, new_state)

func change_state(state: State, new_state: State) -> void:
	if state != current_state:
		return

	if not new_state:
		push_warning("%s - State Not Found - %s" %[TAG, new_state.sname])
		return

	if current_state == new_state:
		return

	if debug: CLogger.d(TAG, "Changing State %s -> %s" % [current_state.sname if current_state else "null", new_state.sname])

	if current_state:
		previous_state = current_state
		current_state.exit()


	transitioned.emit(current_state, new_state)

	current_state = new_state
	current_state_name = new_state.sname

	current_state.enter()
