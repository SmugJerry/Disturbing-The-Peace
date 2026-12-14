extends Node2D
#Town hall



var used_gas_pump = false
var firemen_gone = false
@export var item_id: String = ""
@onready var fireanimation = $AnimatedSprite2D
@onready var firefighteranim = $firefighters
func _ready():
	
	if ProgressManager.has_completed("fireman"):
		firemen_gone = true
	
	if ProgressManager.has_completed("used_match"):
		print("true")

	fireanimation.hide()
	firefighteranim.hide()
	



func _on_left_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Bank.tscn")


func _on_right_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/fire_station.tscn")


func _on_down_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/gas_station.tscn")




func _startfire():
	
	if ProgressManager.has_completed("gas_used_on_townhall"):
		if ProgressManager.has_completed("used_match"):
			if ProgressManager.has_completed("fireman"):
					
				print("fire started")





func animationstuff1():
	
	fireanimation.show()
	fireanimation.play("fire starts")
	await get_tree().create_timer(3).timeout
	firefighteranim.show()
	firefighteranim.play("puttingoutfire")
	await firefighteranim.animation_finished
	fireanimation.hide()
	firefighteranim.play("victory")
	await firefighteranim.animation_finished
	firefighteranim.hide()
	get_tree().change_scene_to_file("res://Scenes/gameover_screen.tscn")


func animationstuff2():
	
	fireanimation.show()
	fireanimation.play("fire starts")
	await get_tree().create_timer(3).timeout




func _on_match_used():

	var inventory = get_tree().get_first_node_in_group("inventory_manager")
	
	if not inventory.has_item("Match"):
		print("You don't have a match!")
		return

	if ProgressManager.has_completed("used_match"):
		print("You've already tried lighting the town hall!")
		return

	#inventory.remove_item("Match")
	ProgressManager.complete_action("used_match")
	
	

	
	

	if not ProgressManager.has_completed("fireman"):

		animationstuff1()

	else:

		animationstuff2()
		await get_tree().create_timer(6).timeout
		print("YOU WIN!!")
		ProgressManager.complete_action("Victory")
		get_tree().change_scene_to_file("res://Scenes/Winscreen.tscn")

func used_gas_can():
	
		
	var inventory = get_tree().get_first_node_in_group("inventory_manager")

	if inventory.has_item("Gas can"):

		print("Used gasoline on town hall!")
		SignalManager.action_completed.emit()
		#inventory.remove_item("Gas can")
		ProgressManager.complete_action("gas_used_on_townhall")

	else:

		print("You don't have any gas!")
		
	_on_match_used()
	_startfire()


	
func _on_town_hall_pressed():

	used_gas_can()
	_on_match_used()
	_startfire()
