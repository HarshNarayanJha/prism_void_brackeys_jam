class_name StaffBaseState
extends State

@export_placeholder("sname") var animation_name: String

## The Staff
var staff: Staff:
	get: return entity as Staff

var player_input: InputHandler:
	get: return staff.player_anchor.current.input

## Weapon Controller
var weapon_controller: WeaponController:
	get: return staff.weapon_controller

## Animation Player
var anim_player: AnimationPlayer:
	get: return staff.animation_player


@onready var default: State = $"../Default"
@onready var cast: State = $"../Cast"
@onready var spell: State = $"../Spell"
@onready var cooldown: State = $"../Cooldown"

func init() -> void:
	super()
	if animation_name.is_empty():
		animation_name = sname

func enter() -> void:
	pass

func exit() -> void:
	pass

func play(anim_name: StringName, speed_multipler: float = 1.0, anim_group: StringName = "staff") -> void:
	anim_player.play("%s/%s" % [anim_group, anim_name], -1, speed_multipler)

func update(_delta: float) -> State:
	return null

func physics_update(_delta: float) -> State:
	return null

func input_update(_event: InputEvent) -> State:
	return null
