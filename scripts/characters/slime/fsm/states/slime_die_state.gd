extends SlimeBaseState

@export var death_process_length := 1.0

func enter() -> void:
	super()
	play(animation_name)

	# Disable player collison only
	slime.set_collision_mask_value(3, 0)
	# slime.collision_shape.set_deferred("disabled", true)

	slime.hurtbox.set_active(false)
	slime.hurtbox.set_active(false)

	get_tree().create_timer(death_process_length).timeout.connect(slime.queue_free)

func physics_update(delta: float) -> State:
	move(delta, true)

	return null
