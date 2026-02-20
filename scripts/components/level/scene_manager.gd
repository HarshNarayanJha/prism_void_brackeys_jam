extends Node

var next_spawn_transition_data: TransitionData

const TAG := "SceneManager"

func transition_to(data: TransitionData) -> void:
	if not data or data.destination_scene.is_empty():
		push_warning("SceneManager: Invalid TransitionData provided.")
		return

	next_spawn_transition_data = data
	# await UIManager.fade_out()

	CLogger.d(TAG, "Transitioning to scene: %s" % data.destination_scene)
	get_tree().call_deferred("change_scene_to_file", data.destination_scene)

	# await UIManager.fade_in()
