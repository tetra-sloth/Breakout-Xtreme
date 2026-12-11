extends Area2D

@export var anim : AnimationPlayer
@export var audio : AudioStreamPlayer

@export var camera : Camera2D

func hit():
	camera.shake(6, 10.0)
	audio.pitch_scale = randf_range(0.6, 1.0)
	audio.play()
	anim.play("hitflash")
