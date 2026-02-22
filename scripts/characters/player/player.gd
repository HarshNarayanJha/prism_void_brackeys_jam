class_name Player
extends CharacterBody3D

# @export var animated_sprite: AnimatedSprite3D
@export var sprite: Sprite3D
@export var animation_player: AnimationPlayer
@export var input: InputHandler
@export var state_machine: StateMachine
@export var mana_controller: ManaController
@export var player_data: PlayerData
@export_range(0, 89.9) var tilt_angle: float = 25.0
@export_range(0, 29.9) var extra_tilt_angle: float = 15.0

@export var staff_socket: Node3D
@export var staff: Staff

@export var health_component: HealthComponent

@export var interaction_socket: Node3D
@export var interaction_controller: InteractionController

@export var hurtbox: Hurtbox

@export var cam_target: Marker3D

var main_camera: PhantomCamera3D	# set by the spawn_manager

## direction currently facing.
var direction := Vector2.RIGHT:
	get: return direction
	set(value):
		if value == direction: return
		direction = value

		if direction.x < 0:
			sprite.flip_h = true
			staff_socket.rotation_degrees = Vector3(0, 180, 0)
			interaction_socket.rotation_degrees = Vector3(0, 180, 0)
			staff.sprite.position.z = -0.01
		elif direction.x > 0:
			sprite.flip_h = false
			staff_socket.rotation_degrees = Vector3.ZERO
			interaction_socket.rotation_degrees = Vector3.ZERO
			staff_socket.position.z = 0.01


func _ready() -> void:
	state_machine.init(self)
	hurtbox.set_active(true)

	health_component.health_data.died.connect(_on_died)

func _process(_delta: float) -> void:
	input.update()

## Update's the sprite's tilt angle to better portray the direction it's moving in.
func update_tilt(dir: Vector2) -> void:
	if dir == Vector2.ZERO:
		sprite.set_rotation_degrees(Vector3.ZERO)
		return

	if dir.y == 0:
		# reset rotation in this case
		sprite.set_rotation_degrees(Vector3.ZERO)
		return

	if dir.x < 0:
		# set rotation based on movement direction (up or down)
		sprite.set_rotation_degrees(Vector3(0, tilt_angle if dir.y > 0 else -tilt_angle, 0))
	elif dir.x > 0:
		sprite.set_rotation_degrees(Vector3(0, -tilt_angle if dir.y > 0 else tilt_angle, 0))
	else:
		# face RIGHT when just moving up or down
		direction = Vector2.RIGHT
		sprite.set_rotation_degrees(Vector3(0, -tilt_angle - extra_tilt_angle if dir.y > 0 else tilt_angle + extra_tilt_angle, 0))

func _on_died() -> void:
	SceneManager.reload_scene()

func _exit_tree() -> void:
	health_component.health_data.died.disconnect(_on_died)
