extends Node2D
#Area 1 script



func _on_up_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Bank.tscn")


func _on_right_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/gas_station.tscn")
