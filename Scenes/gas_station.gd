extends Node2D
#Gas station script



func _on_left_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Area 1.tscn")


func _on_right_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/park.tscn")


func _on_up_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Town Hall.tscn")
