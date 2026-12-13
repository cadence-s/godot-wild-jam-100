class_name Player
extends CharacterBody2D


var control_speed := 300.0


func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * control_speed
	else:
		velocity.x = move_toward(velocity.x, 0, control_speed)

	move_and_slide()
	
	# SPIN.
	rotation += 0.1 * PI
