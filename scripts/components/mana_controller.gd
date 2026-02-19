class_name ManaController
extends Node

@export var mana_data: ManaData

var can_regen: bool = true

func _ready() -> void:
	mana_data.init()

func _process(delta: float) -> void:
	if can_regen:
		mana_data.process_regen(delta)

func consume(amount: float) -> bool:
	return mana_data.consume(amount)

func consume_continuous(rate_per_second: float, delta: float) -> bool:
	return mana_data.consume_continuous(rate_per_second, delta)

func is_fully_depleted() -> bool:
	return mana_data.is_fully_depleted()
