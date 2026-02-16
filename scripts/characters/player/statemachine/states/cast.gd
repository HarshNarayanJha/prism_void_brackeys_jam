extends State

func enter() -> void:
	super()
	play(animation_name)
	parent.staff.enter_cast()
	parent.sprite.set_rotation_degrees(Vector3.ZERO)

func process_physics(delta: float) -> State:
	move(delta, false, false, false)

	if not parent.is_on_floor():
		return fall
	elif not input.cast_held:
		return idle

	return null

func exit() -> void:
	super()
	parent.staff.exit_cast()
