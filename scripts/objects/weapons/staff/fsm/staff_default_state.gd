extends StaffBaseState

func enter() -> void:
	super()
	play(animation_name)

func update(_delta: float) -> State:
	if not GameState.unlocked_staff:
		return null

	if staff.is_casting:
		return cast

	return null
