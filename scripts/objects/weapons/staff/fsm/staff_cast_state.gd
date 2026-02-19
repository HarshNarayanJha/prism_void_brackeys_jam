extends StaffBaseState

func enter() -> void:
	super()
	play(animation_name)

func update(delta: float) -> State:
	staff.aim_staff(delta)

	# if not player_input.cast_held:
	# 	return default
	if not staff.is_casting:
		return default
	elif player_input.spell_primary_just_pressed:
		weapon_controller.set_next_spell(AttackData.AttackType.PROJECTILE)
		return spell
	elif player_input.spell_secondary_held:
		weapon_controller.set_next_spell(AttackData.AttackType.BEAM)
		return spell

	return null
