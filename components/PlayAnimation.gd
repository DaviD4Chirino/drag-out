extends Component
class_name PlayAnimationComponent

@export var animation_player: AnimationPlayer

@export var animation_name: StringName = &""

func _enter_tree() -> void:
	assert(animation_player, "you must provide an animation_player")
	assert(
		animation_player.has_animation(animation_name),
		"Animation player does not have %s" % animation_name
	)

func play():
	animation_player.play(animation_name)
