extends Node

@export var fade_panel: Control
@export var fade_anim: AnimationPlayer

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

func fade_in() -> void:
	fade_anim.play("fade_in")
	await fade_anim.animation_finished

func fade_out() -> void:
	fade_anim.play("fade_out")
	await fade_anim.animation_finished
