class_name Staff
extends Node3D

@export var sprite: Sprite3D
@export var light: Light3D

var disabled := false
var is_casting := false

var angle_limit := 45.0
var aim_speed := 30.0

var tween: Tween

func _ready() -> void:
	light.hide()

func _process(delta: float) -> void:
	if is_casting:
		aim_staff(delta)

func aim_staff(delta: float) -> void:
	# TODO: Make the staff rotate towards mouse cursor, not straight out
	var target_angle := -deg_to_rad(90)
	self.rotation.z = lerp_angle(self.rotation.z, target_angle, aim_speed * delta)

func enter_cast() -> void:
	is_casting = true

	light.show()
	light.light_energy = 0.0
	tween = create_tween()
	tween.tween_property(light, "light_energy", 5.0, 0.8)

func exit_cast() -> void:
	is_casting = false
	light.hide()
	tween.stop()
	tween = null

func disable() -> void:
	disabled = true
	hide()

func enable() -> void:
	disabled = false
	show()
