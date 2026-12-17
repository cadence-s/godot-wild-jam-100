class_name World
extends Node2D


@onready var level: Level = $Level


func _ready() -> void:
	Globals.world = self


func reset() -> void:
	var new_world: World = load(scene_file_path).instantiate()
	Globals.world = new_world
	queue_free()
	add_sibling.call_deferred(new_world)


func do_hitstop(length: float) -> void:
	get_tree().paused = true
	$HitstopTimer.start(length)
	await $HitstopTimer.timeout
	get_tree().paused = false


#region Screenshake (reused from chimera's previous projects)

# how many pixels the screen moves from its base position when strength is maxed out at 1
const MAX_SHAKE_DIST := 4.0
# how many seconds each individual movement takes
const SINGLE_SHAKE_TIME := 0.05
# the maximum radians the direction of the next movement can vary from directly opposite the previous one
const SHAKE_ANGLE_VARIANCE := PI / 2

@onready var initial_position := position

var shake_angle: float
var shake_tween: Tween

var active_shakes: Array[Shake] = []

class Shake:
	var initial_strength: float
	var time_length: float
	var decays: bool
	var progress := 0.0 # goes from 0 to 1 over the course of the time_length

	@warning_ignore("shadowed_variable")
	func _init(strength: float, time_length: float, decays: bool) -> void:
		self.initial_strength = strength
		self.time_length = time_length
		self.decays = decays

	func decay() -> void:
		progress += SINGLE_SHAKE_TIME / time_length

	func calc_current_strength() -> float:
		if decays:
			return maxf(initial_strength * (1.0 - (progress ** 2)), 0.0)
		else:
			return initial_strength

	func is_expired() -> bool:
		return progress >= 1.0

# individual shake strength can range between 0 to 1, see MAX_SHAKE_DIST for actual pixels
func add_shake(strength: float, time_length: float, decays: bool, direction := Vector2.ZERO) -> void:
	active_shakes.append(Shake.new(strength, time_length, decays))
	shake_angle = direction.angle() if direction else randf_range(-PI, PI)
	if shake_tween:
		shake_tween.kill()
	_do_single_shake()

func _do_single_shake() -> void:
	var strength := 0.0
	for shake in active_shakes:
		strength += shake.calc_current_strength()
	strength = minf(strength, 1)
	var movement := Vector2.RIGHT.rotated(shake_angle) * strength * MAX_SHAKE_DIST
	shake_tween = create_tween()
	shake_tween.set_trans(Tween.TRANS_SINE)
	shake_tween.tween_property(self, ^"position", initial_position + movement, SINGLE_SHAKE_TIME)
	await shake_tween.finished
	for index in range(len(active_shakes) - 1, -1, -1):
		var shake := active_shakes[index]
		shake.decay()
		if shake.is_expired():
			active_shakes.pop_at(index)
	if active_shakes:
		shake_angle = -shake_angle + randf_range(-SHAKE_ANGLE_VARIANCE, SHAKE_ANGLE_VARIANCE)
		_do_single_shake()

#endregion
