class_name Hurtbox
extends Area3D

@export var health_component: HealthComponent

@export var collision_shape: CollisionShape3D


func _ready() -> void:
	collision_shape.disabled = true

func set_active(is_active: bool) -> void:
	collision_shape.set_deferred("disabled", not is_active)

	if self.collision_layer == 0 and self.collision_mask == 0:
		assert(false, "Collision Layer or Mask is not set")

func take_damage(amount: int) -> void:
	if health_component == null:
		return

	health_component.take_damage(amount)
