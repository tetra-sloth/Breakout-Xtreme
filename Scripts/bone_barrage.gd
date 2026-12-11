extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(self.rotation)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().get_first_node_in_group("Boss").reset()
	self.queue_free()
