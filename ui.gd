class_name UI
extends Control


func _ready() -> void:
	Globals.ui = self
	display_currency(Persistent.currency)


func display_durability(amount: float) -> void:
	%DurabilityBar.max_value = Persistent.max_durability
	%DurabilityBar.value = amount
	%DurabilityLabel.text = str(int(amount)) + "/" + str(int(Persistent.max_durability))


func display_boost_points(amount: float) -> void:
	%BoostBar.max_value = Persistent.points_to_boost
	%BoostBar.value = amount
	%BoostLabel.text = str(int(amount)) + "/" + str(int(Persistent.points_to_boost))


func display_currency(amount: float) -> void:
	%CurrencyLabel.text = str(int(amount))
