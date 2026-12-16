extends Node2D


var scroll_speed := 300.0


func _physics_process(delta: float) -> void:
	position.x += scroll_speed * delta
