extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.rotation = randi_range(-360, 360)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().get_first_node_in_group("Boss").reset()
	self.queue_free()
