class_name WeaponController
extends Node

@export var weapon_data: WeaponData

var current_spell: AttackData = null

func set_next_spell(spell_type: AttackData.AttackType) -> void:
	current_spell = get_random_spell(spell_type)

func get_random_spell(spell_type: AttackData.AttackType = AttackData.AttackType.PROJECTILE) -> AttackData:
	var arr = weapon_data.spells.filter(func(l): return l.attack_type == spell_type)

	if arr.size() == 0:
		return null

	var random_index = randi() % arr.size()
	current_spell = arr.get(random_index)

	return current_spell

func clear_current_spell() -> void:
	current_spell = null
