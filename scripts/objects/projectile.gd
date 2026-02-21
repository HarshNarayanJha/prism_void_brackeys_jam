class_name Projectile extends Node3D

var moving := false
var velocity := Vector3.ZERO

@export var hitbox: Hitbox
@export_flags_3d_physics var target_hurtbox: int

@export var sfx: AudioStreamPlayer3D

func _ready() -> void:
	hitbox.collision_mask = target_hurtbox
	hitbox.set_active(true)

func _process(delta: float) -> void:
	if moving:
		position += velocity * delta

func shoot(dir: Vector3, speed: float, duration: float) -> void:
	moving = true
	velocity = dir * speed
	get_tree().create_timer(duration).timeout.connect(queue_free)

	self.remove_child(sfx)
	get_tree().root.add_child(sfx)
	sfx.play()
	sfx.finished.connect(sfx.queue_free)
