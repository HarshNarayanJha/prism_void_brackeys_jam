class_name Projectile extends Node3D

var moving := false
var velocity := Vector3.ZERO

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if moving:
		position += velocity * delta

func shoot(dir: Vector3, speed: float, duration: float) -> void:
	moving = true
	velocity = dir * speed
	get_tree().create_timer(duration).timeout.connect(queue_free)
