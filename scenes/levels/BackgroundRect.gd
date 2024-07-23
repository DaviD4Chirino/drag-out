extends TextureRect

@export var speed: float = 0.0

@onready var shader = material

func _process(delta: float) -> void:
	material.set_shader_parameter(&"motion", g.player.velocity.normalized() * speed)
	pass
