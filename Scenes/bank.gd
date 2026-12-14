extends Node2D
#Bank script



func _on_left_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/gas_station.tscn")


func _on_down_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Area 1.tscn")


func _on_right_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Town Hall.tscn")
