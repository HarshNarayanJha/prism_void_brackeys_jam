extends Area3D

@export_range(1.0, 100.0) var flight_force := 20.0

func _ready() -> void:
	self.gravity = flight_force
