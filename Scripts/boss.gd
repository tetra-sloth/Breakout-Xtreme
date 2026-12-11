extends Area2D

@export var camera : Camera2D

@export var left: RayCast2D
@export var right: RayCast2D
@export var up: RayCast2D
@export var down: RayCast2D

@onready var rays := [left, right, up, down]

enum States {

	Idle,
	Attacking

}

@onready var state := States.Idle

var boss_spawn := {}
var free_raycasts: Array[RayCast2D] = []

var ct = down

#var current_ray : Vector3

var attack_weights := {"projectile": 30000,
						"ring": 50000,
						"barrage": 60000}

func _ready() -> void:
	boss_spawn = {
		#left: Vector2(-360, 0),
		#right: Vector2(360, 0),
		#up: Vector2(0, -360),
		#down: Vector2(0, 360),
		left: Vector3(0, 180, 90),
		right: Vector3(360, 180, -90),
		up: Vector3(180, 0, 180),
		down: Vector3(180, 360, 0),
	}
	free_raycasts = [left, right, up, down]


func _process(delta: float) -> void:
	update_rays()


func move():
	self.visible = false
	var c = free_raycasts[randi_range(0, len(free_raycasts)-1)]
	#current_ray = boss_spawn[c]
	if c != ct:
		ct = c
		camera.shake(2.0, 10.0)
		self.global_position = Vector2(boss_spawn[c].x, boss_spawn[c].y)
		self.rotation = deg_to_rad(boss_spawn[c].z)
		self.visible = true
		return
	else:
		move()
	
func update_rays():
	for ray in rays:
		if not ray.is_colliding() and ray not in free_raycasts:
			free_raycasts.append(ray)
		if ray.is_colliding() and ray in free_raycasts:
			free_raycasts.erase(ray)


func spawn_projectile():
	var bone = preload("res://Scenes/bone_projectile.tscn").instantiate()
	bone.global_position = self.global_position
	self.add_sibling(bone)

func bone_ring():
	self.visible = false
	set_state(States.Attacking)
	var ring = preload("res://Scenes/bone_ring.tscn").instantiate()
	ring.global_position = Vector2(180, 180)
	self.add_sibling(ring)

func bone_barrage():
	self.visible = false
	set_state(States.Attacking)
	var barrage = preload("res://Scenes/bone_barrage.tscn").instantiate()
	barrage.global_position = self.global_position
	barrage.rotation = self.rotation
	# camera.shake(10.0, 1.0)
	self.add_sibling(barrage)


func attack():
	set_state(States.Attacking)
	var c = randi_range(0, 60000)
	if c <= attack_weights["projectile"]:
		spawn_projectile()
	elif c <= attack_weights["ring"]:
		bone_ring()
	elif c <= attack_weights["barrage"]:
		bone_barrage()
	

func _on_timer_timeout() -> void:
	if check_state(States.Idle):
		move()
		attack()
		# move()
		# bone_ring()
	#spawn_projectile()

func check_state(check : States):
	return state == check

func set_state(set_to : States):
	state = set_to

func reset():
	state = States.Idle
