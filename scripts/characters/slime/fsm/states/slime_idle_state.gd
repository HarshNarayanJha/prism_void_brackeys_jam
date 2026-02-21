extends SlimeBaseState

@export var wait_time_min := 1.0
@export var wait_time_max := 2.5

var wait_time := 0.0

func enter() -> void:
	super()
	play(animation_name)

	wait_time = randf_range(wait_time_min, wait_time_max)

func physics_update(delta: float) -> State:
	if slime.target != null:
		return chase

	move(delta, true)
	wait_time -= delta

	if not slime.is_on_floor():
		return fall
	elif wait_time <= 0:
		return wander

	return null
