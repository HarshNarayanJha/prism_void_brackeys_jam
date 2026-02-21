class_name Beam
extends Node3D

@export var hitbox: Hitbox
@export_flags_3d_physics var target_hurtbox: int
@export var tick_timer: Timer

@export var sfx: AudioStreamPlayer3D

var _tick_rate: float
var _damage_amount: float


func _ready() -> void:
	hitbox.collision_mask = target_hurtbox
	hitbox.set_active(false)

	tick_timer.wait_time = _tick_rate
	tick_timer.timeout.connect(_on_damage_tick)
	tick_timer.start()

func setup(width: float, max_range: float, tick_rate: float, damage_amount: int) -> void:
	scale.x = width
	scale.y = width
	scale.z = max_range

	_tick_rate = tick_rate
	_damage_amount = damage_amount

	hitbox.damage = damage_amount
	hitbox.set_active(true)
	sfx.play()

func _on_damage_tick() -> void:
	var overlapping_areas = hitbox.get_overlapping_areas()

	for area in overlapping_areas:
		if area is Hurtbox:
			area.take_damage(hitbox.damage)
