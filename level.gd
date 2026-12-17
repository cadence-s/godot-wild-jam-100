class_name Level
extends Node2D


var scroll_speed := 300.0
var speed_mult := 1.0


func _physics_process(delta: float) -> void:
	position.x += scroll_speed * speed_mult * delta
