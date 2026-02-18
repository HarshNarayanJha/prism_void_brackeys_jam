class_name Beam
extends Node3D

func _ready() -> void:
	pass

func shoot(direction: Vector3, duration: float, width: float, max_range: float) -> void:
	self.look_at(global_position + direction)

	scale.x = width
	scale.y = width
	scale.z = max_range

	get_tree().create_timer(duration).timeout.connect(queue_free)
