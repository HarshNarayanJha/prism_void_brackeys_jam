extends PlayerBaseState


@export_category("Idle Bob")
@export var bob_speed: float = 2.0
@export var bob_amplitude: float = 1.2

@export_category("Ground Raycast")
@export var ground_raycast: RayCast3D
@export var ground_swirl: Decal
@export var ground_ray_max_length: float = 50.0

@export var max_shadow_scale: float = 1.0
@export var min_shadow_scale: float = 0.3
@export var shadow_fade_height: float = 15.0

var float_time: float = 0.0

func enter() -> void:
	super()
	play(animation_name)

	ground_raycast.target_position = Vector3.DOWN * ground_ray_max_length

	state_accel_mult = player.player_data.FLIGHT_ACCELERATION_MULTIPLIER
	state_decel_mult = player.player_data.FLIGHT_DECELERATION_MULTIPLIER
	state_speed_mult = player.player_data.FLIGHT_SPEED_MULTIPLIER
	state_gravity_mult = player.player_data.FLIGHT_GRAVITY_MULTIPLIER

	float_time = 0.0

func update(_delta: float) -> State:
	print(ground_raycast.get_collider())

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

	return null

func physics_update(delta: float) -> State:
	move(delta, false)

	if input.vertical_input:
		apply_vertical_movement(delta)
	else:
		float_time += delta
		var target_bob_vel = sin(float_time * bob_speed) * bob_amplitude
		player.velocity.y = move_toward(player.velocity.y, target_bob_vel, player.player_data.ACCELERATION * delta)

	if input.spell_flight_pressed:
		return fall
	elif input.cast_held:
		return cast

	return null

func exit() -> void:
	super()

	state_accel_mult = 1.0
	state_decel_mult = 1.0
	state_speed_mult = 1.0
	state_gravity_mult = 1.0
