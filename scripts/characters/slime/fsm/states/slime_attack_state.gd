extends SlimeBaseState

@export var attack_buffer: float = 0.2
@export var lunge_forward_speed: float = 15.0
@export var lunge_jump_force: float = 8.0

var _attack_timer: float = 0.0

@export var hitbox: Hitbox

@export var sfx: AudioStreamPlayer3D

func enter() -> void:
	super()
	play(animation_name)
	sfx.play()
	_attack_timer = attack_buffer

	hitbox.set_active(true)

	if slime.target != null:
		var dir = slime.global_position.direction_to(slime.target.global_position)
		dir.y = 0
		dir = dir.normalized()

		slime.velocity = dir * lunge_forward_speed
		slime.velocity.y = lunge_jump_force

func physics_update(delta: float) -> State:
	move(delta, true)

	if not slime.is_on_floor():
		return null

	if not anim_player.is_playing():
		_attack_timer -= delta
		if _attack_timer <= 0:
			if slime.target != null:
				return chase
			else:
				return idle

	return null

func exit() -> void:
	super()
	hitbox.set_active(false)
