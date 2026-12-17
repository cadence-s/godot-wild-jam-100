extends Area2D


@export var damage := 1.0
@export var currency_drop := 2.0

@export var destruction_scene: PackedScene


func _on_body_entered(body: Player) -> void:
	var player_died := body.take_damage(damage)
	if player_died:
		return
	
	body.collect_currency(currency_drop)
	
	Globals.world.do_hitstop(0.02)
	
	# screenshake
	var impact_direction := global_position - body.global_position
	Globals.world.add_shake(0.5, 0.5, true, impact_direction)
	
	# destruction effect
	var destruction := destruction_scene.instantiate()
	Globals.world.add_child(destruction)
	destruction.global_position = global_position
	
	queue_free()
