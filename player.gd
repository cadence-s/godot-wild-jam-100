class_name Player
extends CharacterBody2D


var control_speed := 300.0
var durability: float
var boost_points := 0.0


func _ready() -> void:
	durability = Persistent.max_durability
	await get_tree().process_frame
	Globals.ui.display_durability(durability)
	Globals.ui.display_boost_points(boost_points)


func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.y = direction * control_speed
		if direction > 0:
			$AnimatedSprite2D.play("left")
		else:
			$AnimatedSprite2D.play("right")
	else:
		velocity.y = move_toward(velocity.y, 0, control_speed)
		$AnimatedSprite2D.play("default")

	move_and_slide()


func take_damage(damage: float) -> bool: # true = died
	durability -= damage
	Globals.ui.display_durability(durability)
	if durability <= 0:
		Globals.world.reset()
		return true
	return false


func collect_currency(amount: float) -> void:
	boost_points += amount
	Globals.ui.display_boost_points(boost_points)
	Persistent.currency += amount
	Globals.ui.display_currency(Persistent.currency)
