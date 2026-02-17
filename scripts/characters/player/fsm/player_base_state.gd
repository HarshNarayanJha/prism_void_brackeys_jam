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
# @onready var fly: State = $Fly
# @onready var attack: State = $Attack
# @onready var defend: State = $Defend

func init() -> void:
	super()

	if animation_name.is_empty():
		animation_name = sname

func enter() -> void:
	pass

func exit() -> void:
	pass

func play(anim_name: StringName, anim_group: StringName = "player") -> void:
	anim_player.play("%s/%s" % [anim_group, anim_name])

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

	var mult := player.player_data.BASE_ACCELERATION_MULTIPLIER
	if direction:
		# accel
		mult *= player.player_data.AIR_ACCELERATION_MULTIPLIER if fsm.current_state_name == "fall" else 1.0
	else:
		# decel
		mult *= player.player_data.AIR_DECELERATION_MULTIPLIER if fsm.current_state_name == "fall" else 1.0

	var max_s := player.player_data.MAX_SPEED
	match fsm.current_state_name:
		"cast":
			max_s *= player.player_data.CAST_SPEED_MULTIPLER
		_:
			pass

	if direction:
		player.velocity.x = move_toward(player.velocity.x, max_s * direction.x, player.player_data.ACCELERATION * mult * delta)
		player.velocity.z = move_toward(player.velocity.z, max_s * direction.z, player.player_data.ACCELERATION * mult * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.player_data.DECELERATION * mult * delta)
		player.velocity.z = move_toward(player.velocity.z, 0, player.player_data.DECELERATION * mult * delta)

func apply_gravity(delta: float) -> void:
	var g := player.get_gravity().y * player.player_data.BASE_GRAVITY_MULTIPLIER
	match fsm.current_state_name:
		"fall":
			g *= player.player_data.FALL_GRAVITY_MULTIPLIER
		_:
			pass

	var t := player.player_data.TERMINAL_VELOCITY

	player.velocity.y = move_toward(player.velocity.y, t, g * delta)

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
