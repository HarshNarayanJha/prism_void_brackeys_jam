extends SlimeBaseState

func enter() -> void:
	super()
	play(animation_name)

	slime.hurtbox.set_active(false)

func physics_update(delta: float) -> State:
	move(delta, true)

	if anim_player.is_playing():
		return idle

	return null

func exit() -> void:
	super()
	slime.hurtbox.set_active(true)
