extends Node
var max_messages: int = 10
var deployed_messages: Array[Marker2D] = []

const MESSAGE_SCENE: PackedScene = preload ("res://scenes/message.tscn")

func send_message(
	text: String,
	_global_position: Vector2,
	rainbow: bool=false
):
	# var spread = 30

	# _global_position = Vector2(
	# 	randf_range(_global_position.x - spread, _global_position.x + spread),
	# 	randf_range(_global_position.y - spread, _global_position.y + spread)
	# )

	var new_message = MESSAGE_SCENE.instantiate()
	
	new_message.text = text
	new_message.global_position = _global_position
	new_message.rainbow = rainbow
	# print(text)

	self.add_child(new_message)
	handle_message_limit()

func handle_message_limit():
	while deployed_messages.size() > max_messages:
		deployed_messages[0].destroy()