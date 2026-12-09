extends CharacterBody2D

@export var speed = 200

var angular_velocity := 2.0
var radius := 100.0
var pivot := Vector2(320, 180)
var angle := 0.0

func _physics_process(delta):
    var dir = Input.get_axis("left", "right")
    angle += dir * angular_velocity * delta
    self.global_position = pivot + Vector2(radius, 0).rotated(angle)