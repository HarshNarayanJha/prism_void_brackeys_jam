extends State

func enter() -> void:
	super()
	play(animation_name)

func process_physics(delta: float) -> State:
	move(delta, true)

	if parent.is_on_floor():
		return idle

	return null
