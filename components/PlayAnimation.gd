extends Component
class_name PlayAnimationComponent

@export var animation_player: AnimationPlayer

@export var animation_name: StringName = &""

## If this is false, it will start the animation from the beginning on every call
@export var dont_repeat: bool = true

func _enter_tree() -> void:
	assert(animation_player, "you must provide an animation_player")
	assert(
		animation_player.has_animation(animation_name),
		"Animation player does not have %s" % animation_name
	)

func play():
	var is_already_playing: bool = animation_player.current_animation == animation_name

	if is_already_playing and dont_repeat: return

	animation_player.play(animation_name)
