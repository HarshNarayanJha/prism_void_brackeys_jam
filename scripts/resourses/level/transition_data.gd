class_name TransitionData
extends Resource

enum LevelPoint {
	NONE,

	PRELUDE_ENTRY,
	PRELUDE_EXIT,

	VILLAGE1_ENTRY,
	VILLAGE1_EXIT,

	VILLAGE2_ENTRY,
	VILLAGE2_EXIT,

	FOREST_ENTRY,
	FOREST_EXIT,
}

@export_file("*.tscn") var destination_scene: String
@export var target_spawn: LevelPoint
@export var player_facing_right := true
