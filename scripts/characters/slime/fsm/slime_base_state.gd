class_name SlimeBaseState
extends State

@export_placeholder("sname") var animation_name: String

## The Player
var slime: Slime:
	get: return entity as Slime

var player_anchor: Player:
	get: return slime.player_anchor.current

## Animation Player
var anim_player: AnimationPlayer:
	get: return slime.animation_player


@onready var idle: State = $"../Idle"
@onready var fall: State = $"../Fall"
@onready var wander: State = $"../Wander"
@onready var chase: State = $"../Chase"
@onready var attack: State = $"../Attack"
@onready var hurt: State = $"../Hurt"
@onready var die: State = $"../Die"

func init() -> void:
	super()
	if animation_name.is_empty():
		animation_name = sname

	slime.health_component.health_data.died.connect(_on_died)

func enter() -> void:
	super()

func exit() -> void:
	super()

func play(anim_name: StringName, speed_multipler: float = 1.0, anim_group: StringName = "slime") -> void:
	anim_player.play("%s/%s" % [anim_group, anim_name], -1, speed_multipler)

func accelerate(delta: float, dir: Vector2) -> void:
	# Determine movement direction using the camera's right/forward vectors so left/right
	# movement is always relative to the camera orientation.
	var direction := Vector3.ZERO

	if player_anchor and player_anchor.main_camera:
		var cam_basis := player_anchor.main_camera.global_transform.basis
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
		# Fallback to slime orientation if no camera is available.
		direction = (slime.transform.basis * Vector3(dir.x, 0, dir.y)).normalized()

	var max_s := slime.enemy_data.MOVEMENT_SPEED
	var accel := slime.enemy_data.ACCELERATION
	var decel := slime.enemy_data.DECELERATION

	if direction:
		slime.velocity.x = move_toward(slime.velocity.x, max_s * direction.x, accel * delta)
		slime.velocity.z = move_toward(slime.velocity.z, max_s * direction.z, accel * delta)
	else:
		slime.velocity.x = move_toward(slime.velocity.x, 0, decel * delta)
		slime.velocity.z = move_toward(slime.velocity.z, 0, decel * delta)

func apply_gravity(delta: float) -> void:
	var g := slime.get_gravity().y * slime.enemy_data.BASE_GRAVITY_MULTIPLIER

	# If gravity is pushing UP (positive), terminal velocity must be UP (positive).
	# If gravity is pulling DOWN (negative), terminal velocity must be DOWN (negative).
	var t := slime.enemy_data.TERMINAL_VELOCITY
	t = abs(t) * sign(g)

	if g == 0.0:
		t = 0.0

	slime.velocity.y = move_toward(slime.velocity.y, t, abs(g) * delta)

func move(delta: float, apply_g: bool = false, update_direction: bool = true, dir: Vector2 = Vector2.ZERO) -> void:
	accelerate(delta, dir)
	if apply_g: apply_gravity(delta)
	if update_direction: slime.direction = dir

	slime.move_and_slide()

func update(_delta: float) -> State:
	return null

func physics_update(_delta: float) -> State:
	return null

func input_update(_event: InputEvent) -> State:
	return null

func _on_died() -> void:
	slime.health_component.health_data.died.disconnect(_on_died)

	fsm.change_state(fsm.current_state, die)
