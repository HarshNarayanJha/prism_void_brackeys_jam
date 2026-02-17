extends Node

@export var player_scene: PackedScene
@export var spawn_position: Marker3D
@export var main_camera: PhantomCamera3D

@export var placeholder_sprite: Sprite3D

@export var player_anchor: PlayerAnchor

func _ready() -> void:
	await owner.ready

	if not player_scene:
		assert(false, "Player Scene not set")
	if not spawn_position:
		assert(false, "Spawn Position not set")
	if not main_camera:
		assert(false, "Main Camera not set")

	if placeholder_sprite:
		placeholder_sprite.hide()

	var spawn: Player = player_scene.instantiate()

	owner.add_child.call_deferred(spawn)

	main_camera.set_follow_target(spawn.cam_target)
	main_camera.set_look_at_target(spawn.cam_target)

	spawn.main_camera = main_camera
	spawn.global_position = spawn_position.global_position
	spawn.cam_target.global_rotation = spawn_position.global_rotation

	if player_anchor:
		player_anchor.set_current(spawn)

	spawn.input.enable_inputs()
