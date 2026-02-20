extends StaticBody3D

@export var no_staff_interactions: Array[InteractionData]
@export var staff_interactions: Array[InteractionData]

@export var interaction_zone: InteractionZone

func _ready() -> void:
	interaction_zone.interaction_datas = no_staff_interactions

	GameState.unlocked_a_thing.connect(func(thing: InteractionData.Unlockable):
		if thing == InteractionData.Unlockable.STAFF:
			interaction_zone.has_been_triggered = false
			interaction_zone.interaction_datas = staff_interactions
	)
