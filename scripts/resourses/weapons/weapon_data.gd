class_name WeaponData
extends Resource

@export var weapon_name: String
@export_range(1, 5) var damage_multiplier: int = 1


@export var spells: Array[AttackData]
