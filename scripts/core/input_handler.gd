class_name InputHandler
extends Node

@export var debug := false

var active := false

var input_dir := Vector2.ZERO
var vertical_input := 0.0
var cast_held := false

var spell_primary_just_pressed := false
var spell_secondary_held := false
var spell_defense_held := false
var spell_flight_pressed := false

const TAG := "InputHandler"

func update() -> void:
	if not active:
		return

	input_dir = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	vertical_input = Input.get_axis(&"move_up_flight", &"move_down_flight")

	if debug and input_dir:
		CLogger.d(TAG, "Input Dir: %s" % str(input_dir))
	if debug and vertical_input:
		CLogger.d(TAG, "Vertical Input: %s" % str(vertical_input))

	cast_held = Input.is_action_pressed(&"cast")
	spell_primary_just_pressed = Input.is_action_just_pressed(&"spell_primary")

	spell_secondary_held = Input.is_action_pressed(&"spell_secondary")
	spell_defense_held = Input.is_action_pressed(&"spell_defense")

	spell_flight_pressed = Input.is_action_just_pressed(&"spell_flight")

func enable_inputs() -> void:
	CLogger.d(TAG, "Enabling Inputs")
	active = true

func disable_inputs() -> void:
	CLogger.d(TAG, "Disabling Inputs")
	active = false

	input_dir = Vector2.ZERO
	cast_held = false

	spell_primary_just_pressed = false
	spell_secondary_held = false
	spell_defense_held = false

	spell_flight_pressed = false
