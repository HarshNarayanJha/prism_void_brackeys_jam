class_name Staff
extends Node3D

@export var sprite: Sprite3D

var disabled: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func flip_h(flip: bool) -> void:
	if flip:
		sprite.position.z = -0.005
	else:
		sprite.position.z = 0.005

func disable() -> void:
	disabled = true
	hide()

func enable() -> void:
	disabled = false
	show()
