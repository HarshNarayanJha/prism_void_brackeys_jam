extends Node

signal dialogue_shown(text: String)

signal set_interaction_panel(visible: bool)

func show_dialogue(text: String) -> void:
	dialogue_shown.emit(text)

func hide_dialogue_box() -> void:
	dialogue_shown.emit("")

func show_interaction_panel() -> void:
	set_interaction_panel.emit(true)

func hide_interaction_panel() -> void:
	set_interaction_panel.emit(false)
