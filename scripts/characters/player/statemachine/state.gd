class_name State
extends Node

@export var animation_name: StringName

@export_category("States")
@export var idle: State
@export var run: State
@export var fall: State
@export var cast: State

var parent: Player
var fsm: StateMachine

var input: InputHandler:
	get: return parent.input

var animation_player: AnimationPlayer:
	get: return parent.animation_player

func enter() -> void:
	pass

func exit() -> void:
	pass

func play(anim_name: StringName, anim_group: StringName = "player") -> void:
	animation_player.play("%s/%s" % [anim_group, anim_name])

func accelerate(delta: float, dir: Vector2) -> void:
	# Determine movement direction using the camera's right/forward vectors so left/right
	# movement is always relative to the camera orientation.
	var direction := Vector3.ZERO

	if parent.main_camera:
		var cam_basis := parent.main_camera.global_transform.basis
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
		# Fallback to parent orientation if no camera is available.
		direction = (parent.transform.basis * Vector3(dir.x, 0, dir.y)).normalized()

	var mult := parent.player_data.BASE_ACCELERATION_MULTIPLIER
	if direction:
		# accel
		mult *= parent.player_data.AIR_ACCELERATION_MULTIPLIER if fsm.current_state == fall else 1.0
	else:
		# decel
		mult *= parent.player_data.AIR_DECELERATION_MULTIPLIER if fsm.current_state == fall else 1.0

	var max_s := parent.player_data.MAX_SPEED
	match fsm.current_state:
		cast:
			max_s *= parent.player_data.CAST_SPEED_MULTIPLER
		_:
			pass

	if direction:
		parent.velocity.x = move_toward(parent.velocity.x, max_s * direction.x, parent.player_data.ACCELERATION * mult * delta)
		parent.velocity.z = move_toward(parent.velocity.z, max_s * direction.z, parent.player_data.ACCELERATION * mult * delta)
	else:
		parent.velocity.x = move_toward(parent.velocity.x, 0, parent.player_data.DECELERATION * mult * delta)
		parent.velocity.z = move_toward(parent.velocity.z, 0, parent.player_data.DECELERATION * mult * delta)

func apply_gravity(delta: float) -> void:
	var g := parent.get_gravity().y * parent.player_data.BASE_GRAVITY_MULTIPLIER
	match fsm.current_state:
		fall:
			g *= parent.player_data.FALL_GRAVITY_MULTIPLIER
		_:
			pass

	var t := parent.player_data.TERMINAL_VELOCITY

	parent.velocity.y = move_toward(parent.velocity.y, t, g * delta)

func move(delta: float, apply_g: bool = false, update_direction: bool = true, update_tilt: bool = true, dir: Vector2 = input.input_dir) -> void:
	accelerate(delta, dir)
	if apply_g: apply_gravity(delta)
	if update_direction: parent.direction = dir
	if update_tilt: parent.update_tilt(dir)

	parent.move_and_slide()

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	return null
