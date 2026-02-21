extends StaffBaseState


var spell_completed := false
var active_beam: Beam = null

func enter() -> void:
	super()
	spell_completed = false
	active_beam = null

	var current_spell = weapon_controller.current_spell
	play(animation_name, current_spell.charge_speed)

func update(delta: float) -> State:
	var current_spell = weapon_controller.current_spell

	if not GameState.unlocked_beam and current_spell.attack_type == AttackData.AttackType.BEAM:
		return null

	if spell_completed and current_spell.attack_type != AttackData.AttackType.BEAM:
		return cooldown

	if active_beam != null:
		if not player_input.spell_secondary_held or staff.player_anchor.current.mana_controller.is_fully_depleted():
			_end_beam()
			return cooldown

		staff.player_anchor.current.mana_controller.consume_continuous(current_spell.mana_cost, delta)

		active_beam.global_position = staff.projectile_spawn_point.global_position
		var target_pos = staff.get_mouse_world_target()
		if active_beam.global_position.distance_squared_to(target_pos) > 0.01:
			active_beam.look_at(target_pos, Vector3.UP)
			return null

	if not staff.is_casting and active_beam == null:
		return default

	if staff.player_anchor.current.mana_controller.is_fully_depleted():
		if staff.is_casting:
			return cast
		else:
			return default

	return null

func exit() -> void:
	super()

	_end_beam()
	# do not unset weapon_controller.current_spell here as cooldown state need it.
	spell_completed = false
	anim_player.stop()

func _end_beam() -> void:
	if active_beam != null:
		active_beam.queue_free()
		active_beam = null

## Connected to the AnimationPlayer's method call track
func _on_spell_animation_finished() -> void:
	var current_spell = weapon_controller.current_spell

	if current_spell.attack_type == AttackData.AttackType.PROJECTILE:
		do_projectile(current_spell, staff.projectile_spawn_point.global_position)
		staff.player_anchor.current.mana_controller.consume(current_spell.mana_cost)
		spell_completed = true

	elif current_spell.attack_type == AttackData.AttackType.BEAM:
		do_beam(current_spell, staff.projectile_spawn_point.global_position)
	else:
		assert(false, "Unimplemented attack type %s" % str(current_spell.attack_type))

func do_projectile(attack_data: AttackData, spawn_position: Vector3):
	if not attack_data.projectile_spell_scene:
		assert(false, "No spell scene set for projectile spell")

	var spawned: Projectile = attack_data.projectile_spell_scene.instantiate()

	get_tree().root.add_child(spawned)
	spawned.global_position = spawn_position

	spawned.hitbox.damage = weapon_controller.current_spell.base_damage

	var target_pos = staff.get_mouse_world_target()
	if spawned.global_position.distance_squared_to(target_pos) > 0.01:
		spawned.look_at(target_pos, Vector3.UP)

	spawned.shoot(-spawned.global_transform.basis.z, attack_data.projectile_speed, attack_data.projectile_lifetime)

func do_beam(attack_data: AttackData, spawn_position: Vector3):
	if not attack_data.beam_spell_scene:
		assert(false, "No spell scene set for beam spell")

	active_beam = attack_data.beam_spell_scene.instantiate()
	get_tree().root.add_child(active_beam)

	active_beam.global_position = spawn_position

	active_beam.setup(attack_data.beam_width, attack_data.beam_range, attack_data.beam_tick_rate, attack_data.base_damage)
