class_name HealthData
extends Resource

@export var name: String
@export var keep_single := true
@export var max_health: int = 100
var current_health: int

signal health_changed(current: int, max_health: int)
signal died

func init() -> void:
	current_health = max_health
	health_changed.emit(current_health, max_health)

func take_damage(amount: int) -> void:
	if current_health <= 0:
		return

	current_health -= amount
	health_changed.emit(current_health, max_health)

	CLogger.d("HealthData", "%s health Changed: %d / %d" % [self.name, current_health, max_health])

	if current_health <= 0:
		current_health = 0
		died.emit()
		CLogger.d("HealthData", "%s died: %d / %d" % [self.name, current_health, max_health])
