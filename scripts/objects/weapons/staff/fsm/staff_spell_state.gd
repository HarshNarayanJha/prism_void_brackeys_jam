extends StaffBaseState


var spell_completed := false

func enter() -> void:
	super()

	play(animation_name, weapon_controller.current_spell.charge_speed)

func update(_delta: float) -> State:
	if spell_completed:
		return cooldown

	# if player let's go of the casting key, return to default
	# if not player_input.cast_held:
	# 	return default
	if not staff.is_casting:
		return default
	# if player let's go of the beam spell key and current attack was beam, return to previous states
	if not player_input.spell_secondary_held and weapon_controller.current_spell.attack_type == AttackData.AttackType.BEAM:
		if player_input.cast_held:
			return cast
		else:
			return default

	return null

func exit() -> void:
	super()

	# do not unset weapon_controller.current_spell here as cooldown state need it.
	spell_completed = false
	anim_player.stop()

## Connected to the AnimationPlayer's method call track
func _on_spell_animation_finished() -> void:
	if weapon_controller.current_spell.attack_type == AttackData.AttackType.PROJECTILE:
		do_projectile(weapon_controller.current_spell, staff.projectile_spawn_point.global_position)

	elif weapon_controller.current_spell.attack_type == AttackData.AttackType.BEAM:
		do_beam(weapon_controller.current_spell, staff.projectile_spawn_point.global_position)
	else:
		assert(false, "Unimplemented attack type %s" % str(weapon_controller.current_spell.attack_type))

	spell_completed = true

func do_projectile(attack_data: AttackData, spawn_position: Vector3):
	if not attack_data.projectile_spell_scene:
		assert(false, "No spell scene set for projectile spell")

	var spanwed: Projectile = attack_data.projectile_spell_scene.instantiate()

	get_tree().root.add_child(spanwed)
	spanwed.global_position = spawn_position

	spanwed.shoot(staff.get_forward_vector(), attack_data.projectile_speed, attack_data.projectile_lifetime)

func do_beam(attack_data: AttackData, spawn_position: Vector3):
	if not attack_data.beam_spell_scene:
		assert(false, "No spell scene set for beam spell")

	var spanwed: Beam = attack_data.beam_spell_scene.instantiate()

	get_tree().root.add_child(spanwed)
	spanwed.global_position = spawn_position

	spanwed.shoot(staff.get_forward_vector(), attack_data.beam_duration, attack_data.beam_width, attack_data.beam_range)
