extends PlayerBaseState


@export_category("Idle Bob")
@export var bob_speed: float = 2.0
@export var bob_amplitude: float = 1.2

@export var bob_speed_casting: float = 1.0
@export var bob_amplitude_casting: float = 0.6

@export_category("Ground Raycast")
@export var ground_raycast: RayCast3D
@export var ground_swirl: Decal
@export var ground_ray_max_length: float = 50.0

@export var max_shadow_scale: float = 1.0
@export var min_shadow_scale: float = 0.3
@export var shadow_fade_height: float = 15.0

@export_category("Mana")
## Mana Cost per second
@export var flight_mana_cost: float = 10.0

var bob_s: float
var bob_a: float

var float_time: float = 0.0
var is_casting: bool = false

var _last_casting_state := false

func _casting_state_changed(value: bool) -> void:
	if value:
		play("cast", 0.75)
		player.staff.enter_cast()
		player.sprite.set_rotation_degrees(Vector3.ZERO)

		state_accel_mult = player.player_data.CAST_ACCELERATION_MULTIPLIER
		state_decel_mult = player.player_data.CAST_DECELERATION_MULTIPLIER
		state_speed_mult = player.player_data.CAST_SPEED_MULTIPLER

		bob_s = bob_speed_casting
		bob_a = bob_amplitude_casting
	else:
		player.staff.exit_cast()
		enter()

func enter() -> void:
	super()
	play(animation_name)

	ground_raycast.target_position = Vector3.DOWN * ground_ray_max_length

	state_accel_mult = player.player_data.FLIGHT_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.FLIGHT_DECELERATION_MULTIPLIER
	state_speed_mult = player.player_data.FLIGHT_SPEED_MULTIPLIER
	state_gravity_mult = player.player_data.FLIGHT_GRAVITY_MULTIPLIER

	float_time = 0.0

	bob_s = bob_speed
	bob_a = bob_amplitude

	UiManager.show_interaction_panel("G to fall")

func update(_delta: float) -> State:
	# print(ground_raycast.get_collider())

	if not GameState.unlocked_flight:
		return null

	if ground_raycast.is_colliding():
		ground_swirl.show()

		var hit_point = ground_raycast.get_collision_point()
		ground_swirl.global_position = hit_point

		var distance_to_ground = player.global_position.y - hit_point.y

		var height_ratio = clamp(distance_to_ground / shadow_fade_height, 0.0, 1.0)
		var current_scale = lerp(max_shadow_scale, min_shadow_scale, height_ratio)

		ground_swirl.scale = Vector3(current_scale, current_scale, current_scale)
		ground_swirl.albedo_mix = height_ratio
	else:
		ground_swirl.hide()

	if input.cast_held != _last_casting_state:
		is_casting = input.cast_held
		_casting_state_changed(is_casting)
		_last_casting_state = is_casting

	return null

func physics_update(delta: float) -> State:
	if not is_casting:
		move(delta, false)
	else:
		move(delta, false, false, false)

	if not player.mana_controller.consume_continuous(flight_mana_cost, delta):
		return fall

	if input.vertical_input:
		apply_vertical_movement(delta)
	else:
		float_time += delta
		var target_bob_vel = sin(float_time * bob_speed) * bob_amplitude
		player.velocity.y = move_toward(player.velocity.y, target_bob_vel, player.player_data.ACCELERATION * delta)

	if input.spell_flight_cancel_just_pressed:
		return fall

	return null

func exit() -> void:
	player.staff.exit_cast()

	UiManager.hide_interaction_panel()

	super()
