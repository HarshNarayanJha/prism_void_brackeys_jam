class_name ManaData
extends Resource

signal mana_changed(current: float, max_mana: float)
signal mana_depleted

@export_category("Mana Stats")
@export var max_mana: float = 100.0
@export var base_regen_rate: float = 15.0
@export var regen_delay_time: float = 1.0

var current_mana: float
var is_regenerating: bool = true
var _delay_timer: float = 0.0

var _fully_depleted: bool = false

func init() -> void:
	current_mana = max_mana
	emit_mana_changed()

func is_fully_depleted() -> bool:
	return _fully_depleted

func process_regen(delta: float) -> void:
	if not is_regenerating:
		_delay_timer -= delta
		if _delay_timer <= 0.0:
			is_regenerating = true

	elif current_mana < max_mana:
		current_mana = move_toward(current_mana, max_mana, base_regen_rate * delta)
		emit_mana_changed()
	elif current_mana == max_mana:
		_fully_depleted = false

func consume(amount: float) -> bool:
	if current_mana >= amount:
		current_mana -= amount
		_pause_regen()
		emit_mana_changed()
		return true

	mana_depleted.emit()
	_fully_depleted = true
	return false

func consume_continuous(rate_per_second: float, delta: float) -> bool:
	var frame_cost = rate_per_second * delta
	if current_mana >= frame_cost:
		current_mana -= frame_cost
		_pause_regen()
		emit_mana_changed()
		return true

	mana_depleted.emit()
	_fully_depleted = true
	return false

func emit_mana_changed() -> void:
	CLogger.d("Mana Data", "mana Changed: %f / %f" % [current_mana, max_mana])
	mana_changed.emit(current_mana, max_mana)

func _pause_regen() -> void:
	is_regenerating = false
	_delay_timer = regen_delay_time
