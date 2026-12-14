extends Node2D
#Park script



func _on_left_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/gas_station.tscn")





func _on_up_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/fire_station.tscn")
