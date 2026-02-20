extends Control

@export_category("Mana")
@export var mana_data: ManaData
@export var mana_progress: ProgressBar

func _ready() -> void:
	mana_data.mana_changed.connect(_on_mana_changed)
	mana_progress.max_value = mana_data.max_mana
	mana_progress.value = mana_data.current_mana

	if not GameState.unlocked_staff:
		hide()

	GameState.unlocked_a_thing.connect(func(thing: InteractionData.Unlockable):
		if thing == InteractionData.Unlockable.STAFF:
			show()
	)

func _on_mana_changed(current: float, max_mana: float) -> void:
	mana_progress.max_value = max_mana
	mana_progress.value = current
