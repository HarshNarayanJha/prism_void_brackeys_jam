class_name PlayerBaseState
extends State

@export_placeholder("sname") var animation_name: String

## The Player
var player: Player:
	get: return entity as Player

## Input Handler
var input: InputHandler:
	get: return player.input

## Animation Player
var anim_player: AnimationPlayer:
	get: return player.animation_player


@onready var idle: State = $"../Idle"
@onready var run: State = $"../Run"
@onready var fall: State = $"../Fall"
@onready var cast: State = $"../Cast"
@onready var flight: State = $"../Flight"
# @onready var attack: State = $Attack
# @onready var defend: State = $Defend

# Child states will modify these values to change movement and physics properties.
var state_accel_mult: float = 1.0
var state_decel_mult: float = 1.0
var state_speed_mult: float = 1.0
var state_gravity_mult: float = 1.0


func init() -> void:
	super()
	if animation_name.is_empty():
		animation_name = sname

func enter() -> void:
	super()

func exit() -> void:
	super()
	state_accel_mult = 1.0
	state_decel_mult = 1.0
	state_speed_mult = 1.0
	state_gravity_mult = 1.0

func play(anim_name: StringName, speed_multipler: float = 1.0, anim_group: StringName = "player") -> void:
	anim_player.play("%s/%s" % [anim_group, anim_name], -1, speed_multipler)

func accelerate(delta: float, dir: Vector2) -> void:
	# Determine movement direction using the camera's right/forward vectors so left/right
	# movement is always relative to the camera orientation.
	var direction := Vector3.ZERO

	if player.main_camera:
		var cam_basis := player.main_camera.global_transform.basis
		var cam_right := cam_basis.x
		var cam_forward := cam_basis.z

		# Project to XZ plane to ignore camera pitch.
		cam_right.y = 0
		cam_forward.y = 0

		cam_right = cam_right.normalized()
		cam_forward = cam_forward.normalized()

		direction = (cam_right * dir.x) + (cam_forward * dir.y)
		if direction.length_squared() > 0.0:
			direction = direction.normalized()
	else:
		# Fallback to player orientation if no camera is available.
		direction = (player.transform.basis * Vector3(dir.x, 0, dir.y)).normalized()

	var max_s := player.player_data.MAX_SPEED * state_speed_mult
	var accel := player.player_data.ACCELERATION * player.player_data.BASE_ACCELERATION_MULTIPLIER * state_accel_mult
	var decel := player.player_data.DECELERATION * player.player_data.BASE_ACCELERATION_MULTIPLIER * state_decel_mult

	if direction:
		player.velocity.x = move_toward(player.velocity.x, max_s * direction.x, accel * delta)
		player.velocity.z = move_toward(player.velocity.z, max_s * direction.z, accel * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, decel * delta)
		player.velocity.z = move_toward(player.velocity.z, 0, decel * delta)

func apply_gravity(delta: float) -> void:
	var g := player.get_gravity().y * player.player_data.BASE_GRAVITY_MULTIPLIER * player.player_data.BASE_GRAVITY_MULTIPLIER * state_gravity_mult

	# If gravity is pushing UP (positive), terminal velocity must be UP (positive).
	# If gravity is pulling DOWN (negative), terminal velocity must be DOWN (negative).
	var t := player.player_data.TERMINAL_VELOCITY
	t = abs(t) * sign(g)

	if g == 0.0:
		t = 0.0

	player.velocity.y = move_toward(player.velocity.y, t, abs(g) * delta)

func apply_vertical_movement(delta: float, v_dir: float = input.vertical_input) -> void:
	var max_v_speed := player.player_data.MAX_SPEED * state_speed_mult
	var accel := player.player_data.ACCELERATION * player.player_data.BASE_ACCELERATION_MULTIPLIER * state_accel_mult

	player.velocity.y = move_toward(player.velocity.y, max_v_speed * -v_dir, accel * delta)

func move(delta: float, apply_g: bool = false, update_direction: bool = true, update_tilt: bool = true, dir: Vector2 = input.input_dir) -> void:
	accelerate(delta, dir)
	if apply_g: apply_gravity(delta)
	if update_direction: player.direction = dir
	if update_tilt: player.update_tilt(dir)

	player.move_and_slide()

func update(_delta: float) -> State:
	return null

func physics_update(_delta: float) -> State:
	return null

func input_update(_event: InputEvent) -> State:
	return null
