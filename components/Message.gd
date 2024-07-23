extends Component
class_name SendMessageComponent

@export var message: String = ""
@export var rainbow: bool = true
func _enter_tree() -> void:
	assert(owner is Node2D, "You must be a node2d")

func send(_message: Variant=message):
	if not enabled: return
	Messages.send_message(str(_message), owner.global_position, rainbow)
