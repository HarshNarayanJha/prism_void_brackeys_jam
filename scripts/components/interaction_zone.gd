class_name InteractionZone
extends Area3D

@export var interaction_datas: Array[InteractionData]
@export var done_interaction_datas: Array[InteractionData]

@export var player_anchor: PlayerAnchor

@export var text_label: Label3D
@export var door: Door

var has_been_triggered: bool = false

signal interact_finished

func _ready() -> void:
	text_label.text = ""
	text_label.hide()

func interact() -> void:
	player_anchor.current.input.disable_inputs()

	if has_been_triggered:
		await _interact_done()
	else:
		for idata in interaction_datas:
			match idata.interaction_type:
				InteractionData.InteractionType.TEXT:
					print("TEXT: ")
					print(idata.text_dialog)
					print()

					text_label.text = idata.text_dialog
					text_label.show()

					print("Waiting for player to press action key...")
					await player_anchor.current.input.interact_just_pressed_signal

				InteractionData.InteractionType.UNLOCK_THING:
					print("UNLOCK THING")
					print(idata.unlock_event)
					GameState.unlock_thing(idata.unlock_event)

				InteractionData.InteractionType.OPEN_DOOR:
					print("OPEN DOOR")

					door.open_door()

		has_been_triggered = true

	player_anchor.current.input.enable_inputs()
	interact_finished.emit()
	text_label.hide()


func _interact_done() -> void:
	for done_idata in done_interaction_datas:
		match done_idata.interaction_type:
			InteractionData.InteractionType.TEXT:
				print("TEXT: ")
				print(done_idata.text_dialog)
				print()

				text_label.text = done_idata.text_dialog
				text_label.show()

				print("Waiting for player to press action key...")
				await player_anchor.current.input.interact_just_pressed_signal

			InteractionData.InteractionType.UNLOCK_THING:
				print("UNLOCK THING")
				print(done_idata.unlock_event)
				GameState.unlock_thing(done_idata.unlock_event)

			InteractionData.InteractionType.OPEN_DOOR:
				print("OPEN DOOR")
