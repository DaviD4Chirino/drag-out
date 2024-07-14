extends CharacterBody2D
class_name Player

## How long the line is, take note that strength also affects the line length
@export_range(0.0, 1.0, 0.01) var line_length: float = 0
@export var min_strength: float = 25
@export var max_strength: float = 50

@onready var strength: float = 0: set = set_strength
@onready var line: Line2D = $Line2D

var drag_direction: Vector2 = Vector2.ZERO

func _physics_process(delta):
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)

	if collision:
		velocity = velocity.bounce(collision.get_normal())
		velocity = velocity * 0.95

func _on_mouse_drag_dragging(from: Vector2, to: Vector2, direction: Vector2) -> void:
	strength = from.distance_to(to)
	drag_direction = direction
	line.points[1] = (direction * lerpf(0.0, strength, line_length))

func _on_mouse_drag_drag_ended(_position: Vector2) -> void:
	var force: Vector2 = (drag_direction * strength) * - 1

	velocity += force

	drag_direction = Vector2.ZERO
	line.points[1] = Vector2.ZERO

func set_strength(new_strength: float) -> void:
	strength = new_strength
	strength = clampf(strength, min_strength, max_strength)