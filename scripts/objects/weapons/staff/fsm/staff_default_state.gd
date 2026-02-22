extends StaffBaseState

func enter() -> void:
	super()
	play(animation_name)
	if fsm.previous_state and fsm.previous_state != cooldown:
		staff.cast_spell_sprite.play(&"hide")

func update(_delta: float) -> State:
	if not GameState.unlocked_staff:
		return null

	if staff.is_casting and not staff.player_anchor.current.mana_controller.is_fully_depleted():
		return cast

	return null
