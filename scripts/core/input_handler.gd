class_name InputHandler
extends Node

@export var debug := false
# @export_category("Mouse Settings")
# @export var initial_mouse_mode := Input.MouseMode.MOUSE_MODE_CAPTURED
# @export var mouse_sensitivity := 0.005

var input_dir := Vector2.ZERO

const TAG := "InputHandler"

func update() -> void:
	input_dir = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")

	if debug and input_dir:
		CLogger.d(TAG, "Input Dir: %s" % str(input_dir))
