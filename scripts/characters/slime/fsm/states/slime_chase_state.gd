extends SlimeBaseState

@export var attack_range: float = 4.2

func enter() -> void:
	super()
	play(animation_name)

func physics_update(delta: float) -> State:
	if slime.target == null or not is_instance_valid(slime.target):
		return idle

	var dir = slime.global_position.direction_to(slime.target.global_position)
	var dir2 = Vector2(dir.x, dir.z).normalized()

	move(delta, true, true, dir2)

	var distance_to_player = slime.global_position.distance_squared_to(slime.target.global_position)
	if distance_to_player <= attack_range * attack_range:
		return attack

	return null

func exit() -> void:
	super()
