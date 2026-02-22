extends Node

var unlocked_staff := false
var unlocked_flight := false
var unlocked_beam := false

var village1_door_opened := false

var is_new_run := true

signal unlocked_a_thing(thing: InteractionData.Unlockable)

const TAG := "GameState"

func unlock_thing(which: InteractionData.Unlockable) -> void:
	if which == InteractionData.Unlockable.BLANK:
		return

	match which:
		InteractionData.Unlockable.STAFF:
			unlocked_staff = true
			CLogger.l(TAG, "Unlocked STAFF")
		InteractionData.Unlockable.FLIGHT:
			unlocked_flight = true
			unlocked_staff = true
			CLogger.l(TAG, "Unlocked FLIGHT")
		InteractionData.Unlockable.BEAM:
			unlocked_beam = true
			unlocked_staff = true
			CLogger.l(TAG, "Unlocked BEAM")

	unlocked_a_thing.emit(which)

func _unhandled_input(event: InputEvent) -> void:
	if not OS.has_feature("editor"):
		return

	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_1:
			unlock_thing(InteractionData.Unlockable.STAFF)
		elif event.keycode == KEY_2:
			unlock_thing(InteractionData.Unlockable.FLIGHT)
		elif event.keycode == KEY_3:
			unlock_thing(InteractionData.Unlockable.BEAM)
		elif event.keycode == KEY_5:
			get_tree().reload_current_scene()
