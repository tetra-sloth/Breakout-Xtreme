extends Node2D

@export var camera : Camera2D
@export var audio : AudioStreamPlayer
@export var trigger : bool

func _ready() -> void:
	trigger = false

func _process(delta: float) -> void:
	if trigger:
		trigger = false
		camera.shake(5, 40.0)
		audio.play()
		audio.pitch_scale = lerp(audio.pitch_scale, 0.8, 15.0)
