class_name InteractionController
extends Area3D

@export var input_handler: InputHandler

var current_interaction_zone: InteractionZone = null

const TAG := "InteractionController"

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _process(_delta: float) -> void:
	if not current_interaction_zone:
		return

	if input_handler.interact_just_pressed and input_handler.active:
		current_interaction_zone.interact()

func _on_area_entered(area: Area3D) -> void:
	if area is InteractionZone:
		current_interaction_zone = area

		UiManager.show_interaction_panel("E")

		CLogger.d(TAG, area.get_parent().name)

func _on_area_exited(area: Area3D) -> void:
	if area is InteractionZone and area == current_interaction_zone:
		current_interaction_zone = null

		UiManager.hide_interaction_panel()

		CLogger.d(TAG, "No interaction zone")
