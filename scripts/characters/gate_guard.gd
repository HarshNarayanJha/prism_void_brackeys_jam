extends StaticBody3D

@export var no_staff_interactions: Array[InteractionData]
@export var staff_interactions: Array[InteractionData]

@export var no_staff_done_interactions: Array[InteractionData]
@export var staff_done_interactions: Array[InteractionData]

@export var interaction_zone: InteractionZone

@export var door: Door

func _ready() -> void:
	if GameState.unlocked_staff:
		interaction_zone.interaction_datas = staff_interactions
		interaction_zone.done_interaction_datas = staff_done_interactions
		interaction_zone.has_been_triggered = true
		door.open_door()
	else:
		interaction_zone.interaction_datas = no_staff_interactions
		interaction_zone.done_interaction_datas = no_staff_done_interactions

	GameState.unlocked_a_thing.connect(func(thing: InteractionData.Unlockable):
		if thing == InteractionData.Unlockable.STAFF:
			interaction_zone.has_been_triggered = false
			interaction_zone.interaction_datas = staff_interactions
			interaction_zone.done_interaction_datas = staff_done_interactions
	)
