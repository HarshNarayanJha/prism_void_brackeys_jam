extends StaffBaseState

@export var sfx: AudioStreamPlayer3D

func enter() -> void:
	super()
	play(animation_name)

	staff.cast_spell_sprite.play(&"show")

	if not sfx.playing:
		sfx.play()

func update(delta: float) -> State:
	staff.aim_staff(delta)

	if not staff.is_casting:
		return default
	elif player_input.spell_primary_just_pressed:
		weapon_controller.set_next_spell(AttackData.AttackType.PROJECTILE)
		return spell
	elif player_input.spell_secondary_held:
		if not GameState.unlocked_beam:
			return null

		weapon_controller.set_next_spell(AttackData.AttackType.BEAM)
		return spell

	return null

func exit() -> void:
	super()
