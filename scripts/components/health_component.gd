class_name HealthComponent
extends Node

@export var health_data: HealthData

func _ready() -> void:
	if not health_data.keep_single:
		health_data = health_data.duplicate()
	health_data.init()

func take_damage(amount: int) -> void:
	health_data.take_damage(amount)
