extends Control

@export_category("Mana")
@export var mana_data: ManaData
@export var mana_progress: ProgressBar
@export var mana_container: Control

@export_category("Health")
@export var health_data: HealthData
@export var health_progress: ProgressBar

@export_category("Dialogue")
@export var dialogue_box: Control
@export var dialogue_label: Label

# @export_category("Controls")
# @export var controls_staff_label: Label
# @export var controls_flight_label: Label
# @export var controls_beam_label: Label

@export var interaction_panel: Control
@export var interaction_label: Label

@export var reload_button: Button

func _ready() -> void:
	mana_data.mana_changed.connect(_on_mana_changed)
	mana_progress.max_value = mana_data.max_mana
	mana_progress.value = mana_data.current_mana

	health_data.health_changed.connect(_on_health_changed)
	health_progress.max_value = health_data.max_health
	health_progress.value = health_data.current_health

	dialogue_box.hide()
	interaction_panel.hide()

	reload_button.pressed.connect(_reload_level)

	UiManager.dialogue_shown.connect(_on_dialogue_shown)
	UiManager.set_interaction_panel.connect(_set_interaction_panel)

	if not GameState.unlocked_staff:
		mana_container.hide()

	GameState.unlocked_a_thing.connect(func(thing: InteractionData.Unlockable):
		if thing == InteractionData.Unlockable.STAFF:
			mana_container.show()
		# 	controls_staff_label.show()
		# elif thing == InteractionData.Unlockable.FLIGHT:
		# 	controls_flight_label.show()
		# elif thing == InteractionData.Unlockable.BEAM:
		# 	controls_beam_label.show()
	)

func _on_mana_changed(current: float, max_mana: float) -> void:
	mana_progress.max_value = max_mana
	mana_progress.value = current

func _on_health_changed(current: float, max_health: float) -> void:
	health_progress.max_value = max_health
	health_progress.value = current

func _on_dialogue_shown(text: String) -> void:
	if text.is_empty():
		if dialogue_box.visible:
			dialogue_box.hide()
		return

	if not dialogue_box.visible:
		dialogue_box.show()

	dialogue_label.text = text

func _set_interaction_panel(button: String) -> void:
	if button.is_empty():
		interaction_panel.hide()
	else:
		interaction_label.set_text("Press " + button)
		interaction_panel.show()

func _reload_level() -> void:
	SceneManager.reload_scene()
