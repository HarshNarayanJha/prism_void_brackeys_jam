class_name StateMachine
extends Node

@export var starting_state: State

var current_state: State


# Initialize the state machine with the player instance
func init(parent: Player) -> void:
	for child in get_children():
		if child is State:
			child.parent = parent
			child.fsm = self

	change_state(starting_state)

# Change the current state to the new state
func change_state(new_state: State) -> void:
	if current_state:
		current_state.exit()

	current_state = new_state
	current_state.enter()

func process_physics(delta: float) -> void:
	var new_state = current_state.process_physics(delta)
	if new_state and new_state != current_state:
		change_state(new_state)

func process_input(event: InputEvent) -> void:
	var new_state = current_state.process_input(event)
	if new_state and new_state != current_state:
		change_state(new_state)

func process_frame(delta: float) -> void:
	var new_state = current_state.process_frame(delta)
	if new_state and new_state != current_state:
		change_state(new_state)
