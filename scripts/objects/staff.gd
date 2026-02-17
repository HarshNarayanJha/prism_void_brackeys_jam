class_name Staff
extends Node3D

@export var debug: bool = false

@export var animation_player: AnimationPlayer
@export var input_handler: InputHandler
@export var sprite: Sprite3D
@export var light: Light3D

@export_category("Casting")
@export var angle_limit_low: float = 10.0
@export var angle_limit_high: float = 75.0
@export var aim_speed: float = 4.0

@export_category("Attack")
@export var spell_speed: float = 1.0

@export_category("Anchors")
@export var player_anchor: PlayerAnchor

var disabled := false
var is_casting := false

const TAG := "STAFF"

func get_forward_vector() -> Vector3:
	return self.global_basis.y

func _ready() -> void:
	animation_player.play(&"staff/base")

func _process(delta: float) -> void:
	# staff functions only if casting
	if is_casting:
		# aim only if not firing right now
		if animation_player.current_animation != &"staff/fire":
			aim_staff(delta)

		# start the spell fire
		if input_handler.spell_primary_just_pressed:
			start_spell()

## Aims the staff at the mouse
func aim_staff(delta: float) -> void:
	var mouse2d : Vector2 = get_viewport().get_mouse_position()

	var self_pos_3d := get_viewport().get_camera_3d().unproject_position(global_position)
	var self_pos := Vector2(self_pos_3d.x, self_pos_3d.y)

	var dir_vec := mouse2d - self_pos
	var angle := dir_vec.angle()
	var adjusted_angle: float

	if not player_anchor.current.sprite.flip_h:
		# Facing Right, Y UP is -ve, DOWN is +ve
		# Clamp -High (Up) and Low (Down)
		angle = clamp(angle, deg_to_rad(-angle_limit_high), deg_to_rad(angle_limit_low))

		# add 90 and negate to account for staff's initial rotation and rotational direction
		adjusted_angle = -( angle + PI / 2 )
	else:
		# Facing Left, get angle relative to left (-1, 0) to reflect the seam to the right
		var angle_relative := Vector2.LEFT.angle_to(dir_vec)

		# Clamp in this relative space, UP is +ve and DOWN is -ve
		# -low (DOWN) and +high (UP)
		angle_relative = clamp(angle_relative, deg_to_rad(-angle_limit_low), deg_to_rad(angle_limit_high))

		# convert back to world global rotation
		angle = PI + angle_relative

		# add 90 to account for staff's initial rotation and rotational direction
		adjusted_angle = angle + PI / 2


	if debug:
		# CLogger.d("ANGLE", str(rad_to_deg(angle)))

		var dir := get_forward_vector()
		dir = Vector3.RIGHT.rotated(Vector3.FORWARD, angle)
		var mouse3d := global_position + dir * 8.0

		DebugDraw3D.draw_text(global_position, "STAFF", 128)
		DebugDraw3D.draw_text(mouse3d, "MOUSE", 128)
		DebugDraw3D.draw_line(global_position, mouse3d, Color.RED)

	self.rotation.z = lerp_angle(self.rotation.z, adjusted_angle, aim_speed * delta)

## Plays the fire animation
func start_spell() -> void:
	if animation_player.current_animation == &"staff/fire":
		if debug: CLogger.d(TAG, "Already playing fire animation")
		return

	if debug: CLogger.d(TAG, "Starting Spell Animation")
	animation_player.speed_scale = spell_speed
	animation_player.play(&"staff/fire")

func _spell_completed_callback() -> void:
	if not is_casting:
		if debug: CLogger.d(TAG, "Not casting, cannot complete spell")
		return

	animation_player.play(&"staff/cast")
	CLogger.l(TAG, "Fire Animation Completed!")

## Enters the casting state, does nothing if currently firing.
func enter_cast() -> void:
	if animation_player.current_animation == &"staff/fire":
		if debug: CLogger.d(TAG, "Cannot enter cast, play fire right now")
		return

	if debug: CLogger.d(TAG, "Entering Cast Mode")
	is_casting = true
	animation_player.play(&"staff/cast")

## Exits casting and returns to the base animation
func exit_cast() -> void:
	if debug: CLogger.d(TAG, "Exiting Cast Mode, discarding any fire animation or callbacks")
	is_casting = false
	animation_player.play(&"staff/base")

func disable() -> void:
	disabled = true
	hide()

func enable() -> void:
	disabled = false
	show()
