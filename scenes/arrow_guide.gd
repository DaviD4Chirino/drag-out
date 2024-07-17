extends Node2D

@export var length: float = 16.0
# @onready var head_position: Vector2 = points[0]

func _physics_process(_delta: float) -> void:
	if not visible: return
	# look_at(get_global_mouse_position())

	%Body.scale.x = length * 0.1
	%Tail.global_position = %Body/TailPosition.global_position
