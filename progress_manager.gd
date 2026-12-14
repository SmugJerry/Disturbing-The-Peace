extends Node

var completed_actions = {}


func complete_action(action_name: String):
	completed_actions[action_name] = true


func has_completed(action_name: String) -> bool:
	return completed_actions.get(action_name, false)



func reset_progress():
	completed_actions.clear()
