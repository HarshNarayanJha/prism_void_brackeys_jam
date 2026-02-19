class_name PlayerData
extends Resource

@export_category("Accelerations")
## The Base Acceleration Multiplier
@export var BASE_ACCELERATION_MULTIPLIER := 1.0

## Acceleration in Air Multiplier
@export var AIR_ACCELERATION_MULTIPLIER := 0.7

## Deceleration in Air Multiplier
@export var AIR_DECELERATION_MULTIPLIER := 0.3

## Acceleration in CAST Multiplier
@export var CAST_ACCELERATION_MULTIPLIER := 0.1

## Deceleration in CAST Multiplier
@export var CAST_DECELERATION_MULTIPLIER := 0.05

## Acceleration in Flight Multiplier
@export var FLIGHT_ACCELERATION_MULTIPLIER := 0.1

## Deceleration in Flight Multiplier
@export var FLIGHT_DECELERATION_MULTIPLIER := 0.05

## Default Acceleration
@export var ACCELERATION := 50.0

## Default Deceleration
@export var DECELERATION := 65.0


@export_category("Speeds")
## Maximum Movement Speed
@export var MAX_SPEED := 5.0

## Fall Speed Multiplier
@export var FALL_SPEED_MULTIPLIER := 0.7

## Maximum Cast Speed
@export var CAST_SPEED_MULTIPLER := 0.2

## Maximum Flight Speed
@export var FLIGHT_SPEED_MULTIPLIER := 2.4

## Maximum Dash Speed
@export var DASH_SPEED_MULTIPLIER := 3.5


@export_category("Gravity")
## Jump Velocity (Upwards)
@export var JUMP_VELOCITY := -40.0

@export var BASE_GRAVITY_MULTIPLIER := 2.5

## Jump Gravity (Downwards)
@export var JUMP_GRAVITY_MULTIPLIER := 0.8

## Fall Gravity (Downwards)
@export var FALL_GRAVITY_MULTIPLIER := 1.25

## Flight Gravity (Downwards)
@export var FLIGHT_GRAVITY_MULTIPLIER := 0.0

## Terminal Fall Velocity
@export var TERMINAL_VELOCITY := 20.0
