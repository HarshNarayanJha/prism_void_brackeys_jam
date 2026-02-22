extends PlayerBaseState

## Amount of coyote time in seconds
@export var fall_coyote_timer := 0.3

var _coyote_timer := 0.0
var _fall_time := 0.0

func enter() -> void:
	super()
	play(animation_name)

	state_accel_mult = player.player_data.AIR_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.AIR_DECELERATION_MULTIPLIER
	state_speed_mult = player.player_data.FALL_SPEED_MULTIPLIER
	state_gravity_mult = player.player_data.FALL_GRAVITY_MULTIPLIER

	_coyote_timer = 0.0
	_fall_time = 0.0

	if GameState.unlocked_flight:
		UiManager.show_interaction_panel("F")

func physics_update(delta: float) -> State:
	move(delta, true)

	_fall_time += delta

	if input.spell_flight_just_pressed:
		if not GameState.unlocked_flight:
			return null

		return flight
	# ???
	# elif input.cast_held:
	# 	return flight
	elif player.is_on_floor():
		_coyote_timer += delta

		# if fall time is less that what can be preceived as falling, don't play any landing animations...
		if _fall_time < fall_coyote_timer * 2.0:
			return return_state_for_input()

		# play land animation after one third of coyote time
		# if _coyote_timer >= fall_coyote_timer / 3.0:
		# 	play("land", 1 / (1 - fall_coyote_timer / 3.0))
		if _coyote_timer >= 0.0:
			play("land", 1 / fall_coyote_timer)

		if _coyote_timer >= fall_coyote_timer:
			return return_state_for_input()

	else:
		play(animation_name)
		_coyote_timer = 0.0

	return null

func return_state_for_input() -> State:
	if not input.input_dir.is_zero_approx():
		return run
	else:
		return idle

func exit() -> void:
	super()
	UiManager.hide_interaction_panel()
