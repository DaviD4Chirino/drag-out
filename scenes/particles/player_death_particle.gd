extends Node2D
@export var direction: Vector2 = Vector2.UP
@export var speed: float = 100

var t: float = 5.0
func _process(delta: float) -> void:
	position += direction * (speed * delta)
	t -= delta
	if t <= 0.0:
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
