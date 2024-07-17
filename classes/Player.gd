extends CharacterBody2D
class_name Player

@export var strength: float = 15
@export_range(0.0, 1.0, 0.01) var arrow_length: float = 0.3

@export_group("Drag", "drag_")
@export var drag_min_distance: float = 5
@export var drag_max_distance: float = 50

@export var force_absorption: float = 50

# @export var strength: float = 50 # : set = set_strength
var drag_distance: float = 0: set = set_drag_distance

var drag_direction: Vector2 = Vector2.ZERO
var force: float = 0.0
var idle: bool = true

func _physics_process(delta):
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	
		# return

	if collision:
		velocity = velocity.bounce(collision.get_normal())
		if velocity.length() <= 0.0: return
		velocity = velocity.normalized() * (velocity.length() - force_absorption)

func _on_mouse_drag_drag_started(_position: Vector2) -> void:
	
	pass # Replace with function body.

func _on_mouse_drag_dragging(from: Vector2, to: Vector2, direction: Vector2) -> void:
	print(from.distance_to(to))
	# if velocity == Vector2.ZERO: return
	if from.distance_to(to) < drag_min_distance: return
	self.drag_distance = from.distance_to(to)
	
	if not %ArrowGuide.visible: %ArrowGuide.show()

	force = drag_distance * strength
	
	# strength = from.distance_to(to)
	drag_direction = direction
	var length: Vector2 = direction * drag_distance
	%ArrowGuide.length = lerpf(drag_min_distance, (length.length()), arrow_length)
	%ArrowPivotPoint.rotation = direction.angle()
	pass

func _on_mouse_drag_drag_ended(_position: Vector2) -> void:
	if drag_direction == Vector2.ZERO: return

	var new_vel: Vector2 = (drag_direction * (force * 0.1)) * (-1)

	velocity = new_vel

	idle = false

	drag_direction = Vector2.ZERO
	# force = 0.0
	# # line.points[1] = Vector2.ZERO
	%ArrowGuide.hide()
	pass

func set_drag_distance(val: float) -> void:
	drag_distance = val
	drag_distance = clampf(drag_distance, drag_min_distance, drag_max_distance)
# 	# strength = lerp(min_strength, max_strength, strength_lerp)
