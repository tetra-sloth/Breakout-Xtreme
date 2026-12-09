extends Camera2D

@onready var shake_strenght := 0.0 
@onready var shake_fade := 0.0

func shake(intensity: float, fade : float):
	shake_strenght = intensity
	shake_fade = fade


func _physics_process(delta: float) -> void:
	if shake_strenght > 0:
		shake_strenght = lerp(shake_strenght, 0.0, shake_fade * delta)
		offset = Vector2(randf_range(-shake_strenght, shake_strenght), randf_range(-shake_strenght, shake_strenght))
	else:
		offset = Vector2.ZERO
