class_name Player
extends CharacterBody2D


var control_speed := 300.0
var max_durability := 5.0
var durability: float


func _ready() -> void:
	durability = max_durability
	await get_tree().process_frame
	Globals.ui.display_durability(max_durability, durability)


func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.y = direction * control_speed
	else:
		velocity.y = move_toward(velocity.y, 0, control_speed)

	move_and_slide()


func take_damage(damage: float) -> bool: # true = died
	durability -= damage
	Globals.ui.display_durability(max_durability, durability)
	if durability <= 0:
		Globals.world.reset()
		return true
	return false
