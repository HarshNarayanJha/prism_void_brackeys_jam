extends Node

signal dialogue_shown(text: String)

func show_dialogue(text: String) -> void:
	dialogue_shown.emit(text)

func hide_dialogue_box() -> void:
	dialogue_shown.emit("")
