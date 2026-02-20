extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name)

func physics_update(delta: float) -> State:
	move(delta, true)

	if not player.is_on_floor():
		return fall
	elif not input.input_dir.is_zero_approx():
		return run
	elif input.cast_held:
		if not GameState.unlocked_staff:
			return null
		return cast

	return null
