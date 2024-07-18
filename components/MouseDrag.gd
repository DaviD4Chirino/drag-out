extends Component
class_name MouseDragComponent

## if teh drag is below this threshold (in pixels) it wil not count
@export var threshold: float = 50

var is_dragging: bool = false

var starting_position: Vector2 = Vector2.ZERO
var ending_position: Vector2 = Vector2.ZERO
var direction: Vector2 = Vector2.ZERO

signal drag_started(position: Vector2)
signal drag_ended(position: Vector2)
signal dragging(from: Vector2, to: Vector2, direction: Vector2)

func _enter_tree() -> void:
	assert(owner is Node2D, "Owner must be a Node2D")

func _input(event: InputEvent) -> void:
	if not enabled: return
	if event is InputEventMouseButton:
		if event.is_pressed():
			starting_position = owner.get_local_mouse_position()
			is_dragging = true
			drag_started.emit(starting_position)

		if event.is_released():
			is_dragging = false
			drag_ended.emit(ending_position)

	if event is InputEventMouseMotion and is_dragging:
		ending_position = owner.get_local_mouse_position()
		direction = starting_position.direction_to(ending_position)
		# prints(starting_position, ending_position, direction)
		dragging.emit(starting_position, ending_position, direction)
