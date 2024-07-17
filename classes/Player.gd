extends CharacterBody2D
class_name Player

## How long the line is, take note that strength also affects the line length
@export_range(0.0, 1.0, 0.01) var line_length: float = 0
@export var min_strength: float = 25
@export var max_strength: float = 50
@export var force_absorption: float = 50

@export var sensitivity: float = 15

@onready var strength: float = 0: set = set_strength
@onready var line: Line2D = $Line2D

var drag_direction: Vector2 = Vector2.ZERO
## Idle as in it has not received the initial push
var idle: bool = true

func _physics_process(delta):
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	
		# return

	if collision:
		velocity = velocity.bounce(collision.get_normal())
		if velocity.length() <= 0.0: return
		velocity = velocity.normalized() * (velocity.length() - force_absorption)

func _on_mouse_drag_drag_started(_position: Vector2) -> void:
	%ArrowGuide.show()
	pass # Replace with function body.

func _on_mouse_drag_dragging(from: Vector2, to: Vector2, direction: Vector2) -> void:
	strength = from.distance_to(to)
	drag_direction = direction
	var length: Vector2 = direction * lerpf(0.0, strength, line_length)
	%ArrowGuide.length = length.length() * 0.5
	%ArrowPivotPoint.rotation = direction.angle()

func _on_mouse_drag_drag_ended(_position: Vector2) -> void:
	var force: Vector2 = (drag_direction * strength) * - 1

	velocity += force

	idle = false
	
	drag_direction = Vector2.ZERO
	line.points[1] = Vector2.ZERO
	%ArrowGuide.hide()

func set_strength(new_strength: float) -> void:
	strength = new_strength
	strength = clampf(strength, min_strength, max_strength)
	# strength = lerp(min_strength, max_strength, strength_lerp)
