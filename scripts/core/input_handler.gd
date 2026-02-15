class_name InputHandler
extends Node

@export var debug := false

var active := false

var input_dir := Vector2.ZERO
var cast_held := false

const TAG := "InputHandler"

func update() -> void:
	if not active:
		return

	input_dir = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	if debug and input_dir:
		CLogger.d(TAG, "Input Dir: %s" % str(input_dir))

	cast_held = Input.is_action_pressed("cast")

func enable_inputs() -> void:
	active = true

func disable_inputs() -> void:
	active = false
