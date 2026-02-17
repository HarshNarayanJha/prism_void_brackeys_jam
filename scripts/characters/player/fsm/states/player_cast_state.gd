extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name)
	player.staff.enter_cast()
	player.sprite.set_rotation_degrees(Vector3.ZERO)

func physics_update(delta: float) -> State:
	move(delta, false, false, false)

	if not player.is_on_floor():
		return fall
	elif not input.cast_held:
		return idle

	return null

func exit() -> void:
	super()
	player.staff.exit_cast()
