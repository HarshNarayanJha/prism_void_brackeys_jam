extends StaffBaseState

@export var cooldown_timer: Timer

var cooldown_done := false

func enter() -> void:
	super()
	play(animation_name, weapon_controller.current_spell.cooldown_multiplier)

	cooldown_timer.timeout.connect(_transition_to_default)
	cooldown_timer.start(weapon_controller.current_spell.cooldown_multiplier)

	staff.cast_spell_sprite.play(&"hide")

func update(delta: float) -> State:
	staff.aim_staff(delta)

	if cooldown_done:
		if staff.is_casting and not staff.player_anchor.current.mana_controller.is_fully_depleted():
			return cast
		else:
			return default

	return null

func _transition_to_default() -> void:
	cooldown_done = true

func exit() -> void:
	super()

	cooldown_timer.timeout.disconnect(_transition_to_default)
	cooldown_timer.stop()
	cooldown_done = false

	weapon_controller.clear_current_spell()
