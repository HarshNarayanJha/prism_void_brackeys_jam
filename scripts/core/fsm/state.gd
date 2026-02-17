class_name State
extends Node

@export_placeholder("name.to_lower()") var sname: String

## The Entity this state belongs to
var entity: Node:
	get: return entity

## The StateMachine owning the state
var fsm: StateMachine:
	get: return fsm

func init() -> void:
	if sname.is_empty():
		sname = name.to_lower()

func enter() -> void:
	pass

func exit() -> void:
	pass

func update(_delta: float) -> State:
	return null

func physics_update(_delta: float) -> State:
	return null

func input_update(_event: InputEvent) -> State:
	return null
