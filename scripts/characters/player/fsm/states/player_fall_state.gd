extends PlayerBaseState

func enter() -> void:
	super()
	play(animation_name)

	state_accel_mult = player.player_data.AIR_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.AIR_DECELERATION_MULTIPLIER
	state_gravity_mult = player.player_data.FALL_GRAVITY_MULTIPLIER

func physics_update(delta: float) -> State:
	move(delta, true)

	if input.spell_flight_pressed:
		return flight
	elif player.is_on_floor():
		return idle

	return null

func exit() -> void:
	super()

	state_accel_mult = 1.0
	state_decel_mult = 1.0
	state_gravity_mult = 1.0
