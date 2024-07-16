extends Line2D

# @onready var head_position: Vector2 = points[0]

func _enter_tree() -> void:
	assert(points.size() >= 2, " You must have at least 2 points")

func _physics_process(_delta: float) -> void:
	if not visible: return
	var head_vector: Vector2 = points[0]
	var body_vector: Vector2 = points[1]
	print(body_vector)

	%Head.position = head_vector + (Vector2.ONE * 50)
	%Head.rotation = body_vector.direction_to(head_vector).angle()

	# %Body.position = body_vector
	# %Body.rotation = head_vector.direction_to(body_vector).angle()
	# %Body.scale.x = body_vector.direction_to(head_vector).length() * 0.8

	%Tail.rotation = body_vector.direction_to(head_vector).angle()
	%Tail.position = body_vector
