extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name, 0.75)
	player.staff.enter_cast()
	player.sprite.set_rotation_degrees(Vector3.ZERO)

	state_accel_mult = player.player_data.CAST_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.CAST_DECELERATION_MULTIPLIER
	state_speed_mult = player.player_data.CAST_SPEED_MULTIPLER

func update(_delta: float) -> State:
	if not GameState.unlocked_staff:
		return null

	return null

func physics_update(delta: float) -> State:
	move(delta, false, false, false)

	if not player.is_on_floor():
		return fall
	elif not input.cast_held:
		return idle

	return null

func exit() -> void:
	super()
	player.staff.exit_cast()

	state_accel_mult = 1.0
	state_decel_mult = 1.0
	state_speed_mult = 1.0
