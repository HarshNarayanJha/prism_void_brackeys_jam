extends Control

@export var start_button: Button
@export var help_button: Button
@export var credits_button: Button
@export var quit_button: Button

@export var help_container: Control
@export var help_container_close: Button
@export var credits_container: Control
@export var credits_container_close: Button

@export var start_game_data: TransitionData

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	help_button.pressed.connect(_on_help_pressed)
	credits_button.pressed.connect(_on_credits_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	help_container_close.pressed.connect(func(): help_container.hide())
	credits_container_close.pressed.connect(func(): credits_container.hide())

	help_container.hide()
	credits_container.hide()

	start_button.grab_focus()

	# AudioManager.play_music(preload("res://audio/title_theme.ogg"))

func _on_start_pressed() -> void:
	start_button.disabled = true

	SceneManager.transition_to(start_game_data)

func _on_help_pressed() -> void:
	help_container.show()

func _on_credits_pressed() -> void:
	credits_container.show()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _exit_tree() -> void:
	start_button.pressed.disconnect(_on_start_pressed)
	help_button.pressed.disconnect(_on_help_pressed)
	credits_button.pressed.disconnect(_on_credits_pressed)
	quit_button.pressed.disconnect(_on_quit_pressed)
