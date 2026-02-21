extends Node

@export var bgm_player: AudioStreamPlayer

func _ready() -> void:
	pass

func play_music(music_stream: AudioStream) -> void:
	if bgm_player.stream == music_stream and bgm_player.playing:
		return

	bgm_player.stream = music_stream
	bgm_player.play()

func play_sfx(sfx_stream: AudioStream) -> void:
	var sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = sfx_stream
	sfx_player.bus = &"SFX"
	add_child(sfx_player)
	sfx_player.play()

	sfx_player.finished.connect(sfx_player.queue_free)
