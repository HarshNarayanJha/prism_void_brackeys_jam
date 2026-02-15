extends State

func enter() -> void:
	super()
	play(animation_name)
	parent.staff.disable()

func process_physics(delta: float) -> State:
	move(delta)

	if not parent.is_on_floor():
		return fall
	elif input.input_dir.is_zero_approx():
		return idle
	if input.cast_held:
		return cast

	return null

func exit() -> void:
	super()
	parent.staff.enable()
