class_name TransitionZone
extends Area3D

@export var target_transition_data: TransitionData
@export var player_anchor: PlayerAnchor

const TAG := "TransitionZone"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		if player_anchor.current:
			player_anchor.current.input.disable_inputs()

		CLogger.d(TAG, "Player entered transition zone. Transitioning to next scene. %s" % str(target_transition_data.destination_scene))
		SceneManager.transition_to(target_transition_data)
