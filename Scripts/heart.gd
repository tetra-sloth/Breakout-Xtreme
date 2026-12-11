extends Area2D

@export var anim : AnimationPlayer

func hit():
	anim.play("hitflash")
