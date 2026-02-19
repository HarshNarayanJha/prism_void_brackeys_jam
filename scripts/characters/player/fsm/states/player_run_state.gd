extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name)
	player.staff.disable()

	state_accel_mult = 1.0
	state_decel_mult = 1.0
	state_speed_mult = 1.0
	state_gravity_mult = 1.0

func physics_update(delta: float) -> State:
	move(delta)

	if not player.is_on_floor():
		return fall
	elif input.input_dir.is_zero_approx():
		return idle
	if input.cast_held:
		return cast

	return null

func exit() -> void:
	super()
	player.staff.enable()
