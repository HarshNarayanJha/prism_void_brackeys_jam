extends State

func enter() -> void:
	super()
	play(animation_name)

func process_physics(delta: float) -> State:
	move(delta)

	if not parent.is_on_floor():
		return fall
	elif not input.input_dir.is_zero_approx():
		return run
	elif input.cast_held:
		return cast

	return null
