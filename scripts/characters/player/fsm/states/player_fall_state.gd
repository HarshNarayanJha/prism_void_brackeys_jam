extends PlayerBaseState

## Amount of coyote time in seconds
@export var fall_coyote_timer := 0.3

var _coyote_timer := 0.0

func enter() -> void:
	super()
	play(animation_name)

	state_accel_mult = player.player_data.AIR_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.AIR_DECELERATION_MULTIPLIER
	state_speed_mult = player.player_data.FALL_SPEED_MULTIPLIER
	state_gravity_mult = player.player_data.FALL_GRAVITY_MULTIPLIER

	_coyote_timer = 0

func physics_update(delta: float) -> State:
	move(delta, true)

	if input.spell_flight_pressed:
		return flight
	# ???
	# elif input.cast_held:
	# 	return flight
	elif player.is_on_floor():
		if _coyote_timer >= fall_coyote_timer / 3.0:
			play("land", 1 / (1 - fall_coyote_timer / 3.0))

		_coyote_timer += delta

		if _coyote_timer >= fall_coyote_timer:
			if not input.input_dir.is_zero_approx():
				return run
			else:
				return idle
	else:
		play(animation_name)
		_coyote_timer = 0.0

	return null

func exit() -> void:
	super()
