class_name Player
extends CharacterBody2D


var control_speed := 300.0
var durability: float
var boost_points := 0.0
var boosting := false


func _ready() -> void:
	durability = Persistent.max_durability
	await get_tree().process_frame
	Globals.ui.display_durability(durability)
	Globals.ui.display_boost_points(boost_points)


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.y = direction * control_speed
		if not boosting:
			if direction > 0:
				$AnimatedSprite2D.play("left")
			else:
				$AnimatedSprite2D.play("right")
	else:
		velocity.y = move_toward(velocity.y, 0, control_speed)
		if not boosting:
			$AnimatedSprite2D.play("default")
	
	if boost_points <= 0:
		boost_points = 0
		boost(false)
	else:
		if Input.is_action_pressed("ui_accept"):
			boost(true)
		else:
			boost(false)
		
	if boosting:
		boost_points -= Persistent.boost_point_drain * delta
		Globals.ui.display_boost_points(boost_points)
		$AnimatedSprite2D.play("boost")
	
	move_and_slide()


func take_damage(damage: float) -> bool: # true = died
	# boost full invuln
	if boosting:
		return false
	
	durability -= damage
	Globals.ui.display_durability(durability)
	
	if durability <= 0:
		Globals.world.reset()
		return true
	
	return false


func collect_currency(amount: float) -> void:
	boost_points = min(boost_points + amount, Persistent.points_to_boost)
	Globals.ui.display_boost_points(boost_points)
	Persistent.currency += amount
	Globals.ui.display_currency(Persistent.currency)


func boost(on: bool) -> void:
	if on and not boosting:
		boosting = true
		Globals.world.level.speed_mult = Persistent.boost_speed_mult
	elif boosting:
		boosting = false
		Globals.world.level.speed_mult = 1.0
