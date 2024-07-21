extends Projectile

@export var colors: Array[Color] = []

func _ready() -> void:
	%Sprite.self_modulate = colors.pick_random()
	speed = randf_range(150.0, 250.0)
	%Sprite.play(&"flying")

func _on_timeout() -> void:
	direction = Vector2.ZERO
	%Sprite.play(&"detonation")
	%Sprite.animation_finished.connect(func(): queue_free())
