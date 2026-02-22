extends Node

var next_spawn_transition_data: TransitionData

const TAG := "SceneManager"

func transition_to(data: TransitionData) -> void:
	if not data or data.destination_scene.is_empty():
		push_warning("SceneManager: Invalid TransitionData provided.")
		return

	next_spawn_transition_data = data
	await UiManager.fade_in()

	CLogger.d(TAG, "Transitioning to scene: %s" % data.destination_scene)
	get_tree().call_deferred("change_scene_to_file", data.destination_scene)

	await UiManager.fade_out()

func change_scene(file: String) -> void:
	await UiManager.fade_in()

	CLogger.d(TAG, "Changing to scene file: %s" % file)
	get_tree().change_scene_to_file(file)

	await UiManager.fade_out()

func reload_scene() -> void:
	await UiManager.fade_in()

	CLogger.d(TAG, "Reloading scene")
	get_tree().reload_current_scene()

	await UiManager.fade_out()
