class_name Slime
extends CharacterBody3D

@export var sprite: Sprite3D
@export var animation_player: AnimationPlayer
@export var collision_shape: CollisionShape3D
@export var state_machine: StateMachine
@export var health_component: HealthComponent
@export var detection_zone: Area3D
@export var enemy_data: EnemyData

@export var player_anchor: PlayerAnchor

@export var hurtbox: Hurtbox
@export var hitbox: Hitbox

var target: Node3D = null

## direction currently facing.
var direction := Vector2.LEFT:
	get: return direction
	set(value):
		if value == direction: return
		direction = value

		if direction.x < 0:
			sprite.flip_h = true
		elif direction.x > 0:
			sprite.flip_h = false


func _ready() -> void:
	state_machine.init(self)
	hitbox.damage = enemy_data.ATTACK_DAMAGE
	hitbox.set_active(false)
	hurtbox.set_active(true)

	detection_zone.body_entered.connect(_on_body_entered)
	detection_zone.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		target = body

func _on_body_exited(body: Node3D) -> void:
	if body == target:
		target = null
