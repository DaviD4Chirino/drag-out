extends Node2D
class_name ParticleDeployer

@export var scene: PackedScene

@export_group("config")
@export var amount: int = 6
@export_range(0.0, 360.0, 0.01) var spread: float = 180
func _enter_tree() -> void:
	assert(scene.get(&"direction") == null, "The scene must have a direction variable")