extends CharacterBody2D
class_name Player

@export var strength: float = 15
@export_range(0.0, 1.0, 0.01) var arrow_length: float = 0.3

## When dragging, how slow will the engine become
@export_range(0.0, 1.0, 0.01) var slowdown_scale = 0.5

@export_group("Drag", "drag_")
@export var drag_min_distance: float = 5
@export var drag_max_distance: float = 50

@export var force_absorption: float = 50

var drag_distance: float = 0: set = set_drag_distance

var drag_direction: Vector2 = Vector2.ZERO
var force: float = 0.0
var idle: bool = true:
	set(val):
		var previous_val: bool = idle
		idle = val
		if previous_val == true and val == false:
			SignalBus.player_initial_movement.emit()

func _ready() -> void:
	g.player = self

func _physics_process(delta):
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		# if velocity.length() <= 0.0: return
		# velocity = velocity.normalized() * (velocity.length() - force_absorption)

func _on_mouse_drag_drag_started(_position: Vector2) -> void:
	# Engine.time_scale = slowdown_scale
	pass

func _on_mouse_drag_dragging(from: Vector2, to: Vector2, direction: Vector2) -> void:
	if from.distance_to(to) < drag_min_distance: return
	self.drag_distance = from.distance_to(to)
	
	if not %ArrowGuide.visible: %ArrowGuide.show()

	force = drag_distance * strength
	
	# strength = from.distance_to(to)
	drag_direction = direction
	var length: Vector2 = direction * drag_distance
	%ArrowGuide.length = lerpf(drag_min_distance, (length.length()), arrow_length)
	%ArrowPivotPoint.rotation = direction.angle()

func _on_mouse_drag_drag_ended(_position: Vector2) -> void:
	# Engine.time_scale = 1.0
	if drag_direction == Vector2.ZERO: return

	var new_vel: Vector2 = (drag_direction * (force * 0.1)) * (-1)

	velocity = new_vel

	if idle:
		self.idle = false

	drag_direction = Vector2.ZERO
	%ArrowGuide.hide()

func set_drag_distance(val: float) -> void:
	drag_distance = val
	drag_distance = clampf(drag_distance, drag_min_distance, drag_max_distance)

func _on_hurtbox_area_entered(_area: Area2D) -> void:
	%Health.damage(1)

func _on_health_died() -> void:
	SignalBus.played_died.emit()
	
	pass # Replace with function body.
