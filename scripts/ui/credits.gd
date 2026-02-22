extends Control

@export var back_button: Button
@export_file_path("*.tscn") var main_menu_scene: String

@export var music: AudioStream

func _ready() -> void:
	back_button.pressed.connect(_on_back_button_pressed)

	AudioManager.play_music(music)

func _on_back_button_pressed():
	SceneManager.change_scene(main_menu_scene)

func _exit_tree() -> void:
	back_button.pressed.disconnect(_on_back_button_pressed)
