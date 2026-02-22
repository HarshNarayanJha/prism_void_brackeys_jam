extends Node

@export var player_scene: PackedScene

@export var spawn_points: Dictionary[TransitionData.LevelPoint, Marker3D]
@export var default_spawn_point: Marker3D

@export var placeholder_sprites: Array[Sprite3D]
@export var main_camera: PhantomCamera3D

@export var player_anchor: PlayerAnchor

@export var bgm: AudioStream

const TAG := "PlayerSpawner"

func _ready() -> void:
	# await owner.ready

	if not player_scene:
		assert(false, "Player Scene not set")
	if not spawn_points.size():
		assert(false, "Spawn Points not set")
	if not main_camera:
		assert(false, "Main Camera not set")

	for ps in placeholder_sprites:
		ps.hide()

	var spawn_td := SceneManager.next_spawn_transition_data

	if spawn_td and spawn_td.target_spawn != TransitionData.LevelPoint.NONE:
		if spawn_points.has(spawn_td.target_spawn):
			_spawn_player(spawn_points.get(spawn_td.target_spawn), spawn_td.player_facing_right)
		else:
			CLogger.e(TAG, "Set next target point not found in current Player Spawner. Spawning at the default spawn point.")
			_spawn_player(default_spawn_point)
	else:
		CLogger.e(TAG, "Next target not set for player spawner in SceneManager. Spawning at the default spawn point.")
		_spawn_player(default_spawn_point)

	AudioManager.play_music(bgm)

func _spawn_player(spawn_point: Marker3D, facing_right := true) -> void:
	if spawn_point:
		CLogger.d(TAG, "Spawning player at spawn point: %s, facing right: %s" % [spawn_point.name, facing_right])
		var spawn: Player = player_scene.instantiate()

		owner.add_child.call_deferred(spawn)
		# To let state_machine initialize itself so that it doesn't overwrite the initial direction
		# TODO: Is this safe?
		await spawn.ready

		spawn.main_camera = main_camera
		spawn.global_position = spawn_point.global_position
		spawn.global_rotation = spawn_point.global_rotation
		spawn.cam_target.global_rotation = spawn_point.global_rotation

		if player_anchor:
			player_anchor.set_current(spawn)

		main_camera.set_follow_target(spawn.cam_target)
		main_camera.set_look_at_target(spawn.cam_target)

		SceneManager.next_spawn_transition_data = null

		# Don't forget to enable the inputs after unsetting next_target_spawn, and before setting facing direction
		spawn.input.enable_inputs()

		await spawn.input.ready

		if not facing_right:
			spawn.direction = Vector2.LEFT
	else:
		assert(false, "Spawn point is null")
