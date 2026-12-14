extends Node2D



var meter_points: int = 0

var level_2 = 5
var level_3 = 11
var level_4 = 20


func _ready():
	SignalManager.action_completed.connect(_on_signal_manager_action_completed)

func add_points(amount: int):
	meter_points += amount

func subtract_points(amount: int):
	meter_points -= amount
	
	
	
func next_level():
	if meter_points > 5:
		print("Next level")
		return
	


func _on_signal_manager_action_completed():
	add_points(1)
	print("You have points")
	if meter_points >= level_2:
		print("level 2")
	if meter_points >= level_3:
		print("level 3")
	if meter_points >= level_4:
		print("level 4")
	
	
	



	
