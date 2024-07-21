extends Node2D
class_name Projectile

@export var direction: Vector2 = Vector2.UP
@export var speed: float = 100

@export var lifetime: float = 5.0
signal timeout

func _process(delta: float) -> void:
	position += direction * (speed * delta)
	lifetime -= delta
	if lifetime <= 0.0:
		timeout.emit()