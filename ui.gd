class_name UI
extends Control


func _ready() -> void:
	Globals.ui = self


func display_durability(maximum: float, current: float) -> void:
	%DurabilityBar.max_value = maximum
	%DurabilityBar.value = current
