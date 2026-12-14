extends TextureButton

@export var item_name: String = ""
@export var item_id: String = ""


func _ready():
	
	if ProgressManager.has_completed(item_id):
		queue_free()
	


func _on_pressed():
	
	var inventory = get_tree().get_first_node_in_group("inventory_manager")
	var result = inventory.add_item(item_name)
	if result:
		ProgressManager.complete_action(item_id)
		queue_free()
