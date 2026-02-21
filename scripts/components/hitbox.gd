class_name Hitbox
extends Area3D

@export var damage: int
@export var disable_on_hit: bool = false

@export var collision_shape: CollisionShape3D

func _ready() -> void:
	await owner.ready

	area_entered.connect(_on_area_entered)
	collision_shape.disabled = true

	if self.collision_layer == 0 and self.collision_mask == 0:
		assert(false, "Collision Layer or Mask is not set")

func set_active(is_active: bool) -> void:
	collision_shape.set_deferred("disabled", not is_active)

func _on_area_entered(area: Area3D) -> void:
	if area is Hurtbox:
		if area.owner == self.owner:
			return

		var hurtbox := area as Hurtbox
		hurtbox.take_damage(damage)

		if disable_on_hit:
			set_deferred(&"monitoring", false)
			owner.queue_free()
