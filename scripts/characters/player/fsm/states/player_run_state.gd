extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name)
	player.staff.disable()

func physics_update(delta: float) -> State:
	move(delta, true)

	if not player.is_on_floor():
		return fall
	elif input.input_dir.is_zero_approx():
		return idle
	if input.cast_held:
		if not GameState.unlocked_staff:
			return null

		return cast

	return null

func exit() -> void:
	super()
	player.staff.enable()
