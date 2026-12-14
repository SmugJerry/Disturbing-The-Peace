extends Node2D
#Main Menu script



func _on_quit_pressed():
	get_tree().quit()


func _on_retry_pressed():
	ProgressManager.reset_progress()
	InventoryManager.reset_inventory()
	get_tree().change_scene_to_file("res://Scenes/park.tscn")
