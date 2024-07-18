extends Resource
class_name BulletSpawnerData
@export var bullet_scene: PackedScene
@export var direction: Vector2 = Vector2.RIGHT
@export var number_of_bullets: int = 1
@export_range(0.0, 360.0, 0.01) var spread: float

## The number of times the bullet will be fired
@export var shots: int = 10
@export var delay_between_shots: float = 0.5
@export_range(0.0, 360.0, 0.01) var rotate_each_shot: float = 0.0
## if the owner is moving, this will update the bullet position based
## on the owner position, it ignores it if its 0
var bullet_origin: Node
