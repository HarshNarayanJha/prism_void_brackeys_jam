extends SlimeBaseState

func enter() -> void:
	super()
	play(animation_name)

func physics_update(delta: float) -> State:
	move(delta, true)

	if slime.is_on_floor():
		return idle

	return null

func exit() -> void:
	super()
