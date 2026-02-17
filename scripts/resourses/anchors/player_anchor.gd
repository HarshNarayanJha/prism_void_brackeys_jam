class_name PlayerAnchor
extends Resource

var current: Player:
	get: return _player

var _player: Player

signal player_updated(player: Player)

func set_current(target: Player) -> void:
	if target and target != _player:
		_player = target
		player_updated.emit(current)
