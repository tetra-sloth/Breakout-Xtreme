extends Area2D

@export var left: RayCast2D
@export var right: RayCast2D
@export var up: RayCast2D
@export var down: RayCast2D

@onready var rays := [left, right, up, down]

var boss_spawn := {}
var free_raycasts: Array[RayCast2D] = []

func _ready() -> void:
	boss_spawn = {
		left: Vector2(-360, 0),
		right: Vector2(360, 0),
		up: Vector2(0, -360),
		down: Vector2(0, 360),
	}
	free_raycasts = [left, right, up, down]


func _process(delta: float) -> void:
	print(free_raycasts.size())
	update_rays()


func update_rays():
	for ray in rays:
		if not ray.is_colliding() and ray not in free_raycasts:
			free_raycasts.append(self)
		if ray.is_colliding() and ray in free_raycasts:
			free_raycasts.erase(self)
