extends StaffBaseState

func enter() -> void:
	super()
	play(animation_name)

func update(_delta: float) -> State:
	if staff.is_casting:
		return cast
	# if player_input.cast_held:
	# 	return cast

	return null
