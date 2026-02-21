class_name InteractionData
extends Resource

enum InteractionType {
	UNLOCK_THING,
	OPEN_DOOR,
	TEXT,
	JINGLE
}

enum Unlockable {
	BLANK,

	STAFF,
	FLIGHT,
	BEAM
}

@export var interaction_type: InteractionType = InteractionType.TEXT

@export_group("Unlock", "unlock_")
@export var unlock_event: Unlockable

@export_group("Text", "text_")
@export_multiline var text_dialog: String = "Hi! Hello! Ciao!"

@export_group("Jingle", "jingle_")
@export var jingle_sfx: AudioStream
