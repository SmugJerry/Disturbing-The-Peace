extends Node2D
#Area 1 script



func _on_left_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/Town Hall.tscn")


func _on_down_arrow_pressed():
	get_tree().change_scene_to_file("res://Scenes/park.tscn")
