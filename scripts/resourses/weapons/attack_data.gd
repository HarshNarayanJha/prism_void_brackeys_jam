class_name AttackData
extends Resource

enum AttackType {
	PROJECTILE,
	BEAM,
	MAGIC
}

@export_category("Identity")
## Name of the attack/spell
@export var attack_name: String
## A Short description
@export_multiline var attack_description: String
## Type of the spell
@export var attack_type: AttackType
## Mana cost of the spell. Heavy spells cost more.
@export var mana_cost: int = 10
## Speed Multiplier of charging the spell before fire after the cooldown. Default is 1 second.
@export_range(0.1, 10.0) var charge_speed: float = 1.0
## Cooldown multiplier after performing the attack. Base duration is 1 second.
@export_range(0.1, 120.0) var cooldown_multiplier: float = 1.0


@export_category("Damage")
## Base damage by the spell.
@export_range(0, 10) var base_damage: int = 0


@export_group("Projectile Props", "projectile_")
## Projectile scene
@export var projectile_spell_scene: PackedScene
## One shot sound to play when firing the spell.
@export var projectile_cast_sound: AudioStream
## Speed at which the fired projectile moves.
@export_range(1, 100) var projectile_speed: int = 1
## How long the projectile will live for.
@export_range(2, 10) var projectile_lifetime: int = 5
## How many enemies can be pierced by the projectile. 0 means it will vanish after one hit.
@export_range(0, 5) var projectile_pierce_count: int = 0


@export_group("Beam Props", "beam_")
## Beam scene
@export var beam_spell_scene: PackedScene
## sound loop to play while firing the beam.
@export var beam_cast_sound: AudioStream
## Width of the beam.
@export_range(1, 20) var beam_width: int = 1
## How long the beam will last for. This is also the duration of the attack.
@export_range(1.0, 10.0) var beam_duration: float = 2.0
## Beam damaging rate since it is continous.
@export_range(0.1, 1.0) var beam_tick_rate: float = 0.2
## Max distance of the beam.
@export_range(5.0, 100.0) var beam_range: float = 10.0
