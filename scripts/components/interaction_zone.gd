class_name InteractionZone
extends Area3D

@export var interaction_datas: Array[InteractionData]
@export var done_interaction_datas: Array[InteractionData]

@export var player_anchor: PlayerAnchor

@export var door: Door

var has_been_triggered: bool = false

signal interact_finished

func _ready() -> void:
	UiManager.hide_dialogue_box()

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

					UiManager.show_dialogue(idata.text_dialog)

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
	UiManager.hide_dialogue_box()


func _interact_done() -> void:
	for done_idata in done_interaction_datas:
		match done_idata.interaction_type:
			InteractionData.InteractionType.TEXT:
				print("TEXT: ")
				print(done_idata.text_dialog)
				print()

				UiManager.show_dialogue(done_idata.text_dialog)

				print("Waiting for player to press action key...")
				await player_anchor.current.input.interact_just_pressed_signal

			InteractionData.InteractionType.UNLOCK_THING:
				print("UNLOCK THING")
				print(done_idata.unlock_event)
				GameState.unlock_thing(done_idata.unlock_event)

			InteractionData.InteractionType.OPEN_DOOR:
				print("OPEN DOOR")
