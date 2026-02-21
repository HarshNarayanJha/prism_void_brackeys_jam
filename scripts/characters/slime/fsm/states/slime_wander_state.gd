extends SlimeBaseState

@export var wait_time_min := 1.0
@export var wait_time_max := 3.0

@export var sfx: AudioStreamPlayer3D

var wander_time: float = 0.0
var wander_direction: Vector2 = Vector2.ZERO

func enter() -> void:
	super()
	play(animation_name)

	wander_time = randf_range(wait_time_min, wait_time_max)
	var random_angle = randf() * TAU
	wander_direction = Vector2(cos(random_angle), sin(random_angle)).normalized()

	sfx.play()

func physics_update(delta: float) -> State:
	if slime.target != null:
		return chase

	move(delta, true, true, wander_direction)

	wander_time -= delta
	if not slime.is_on_floor():
		return fall
	elif wander_time <= 0:
		return idle

	return null

func exit() -> void:
	super()

	sfx.stop()
