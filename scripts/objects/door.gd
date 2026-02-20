class_name Door extends Node3D

@export var anim_player: AnimationPlayer
@export var initial_open := false

var _is_open := false

func _ready() -> void:
	if initial_open:
		_is_open = true
		anim_player.play(&"door/open", 0)
	else:
		anim_player.play(&"door/close", 0)

func open_door() -> void:
	if not _is_open:
		anim_player.play(&"door/open")
		_is_open = true

func close_door() -> void:
	if _is_open:
		anim_player.play(&"door/close")
		_is_open = false
