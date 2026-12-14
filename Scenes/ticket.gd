extends TextureButton

@export var item_name: String = ""
@export var item_id: String = ""
@onready var dialogue1 = $"../Yougotticketdialogue"
@onready var dialogue2 = $"../Treatforcommunitydialogue"
@onready var ticketbutton = $"."

func _ready():
	hide()
	if ProgressManager.has_completed(item_id):
		queue_free()
	dialogue1.hide()
	dialogue2.hide()


func _on_pressed():
	
	ticketbutton.hide()
	var inventory = get_tree().get_first_node_in_group("inventory_manager")
	var result = inventory.add_item(item_name)
	if result:
		ProgressManager.complete_action(item_id)
		dialogue1.show()
		await get_tree().create_timer(3).timeout
		dialogue1.hide()
		dialogue2.show()
		await get_tree().create_timer(3).timeout
		dialogue2.hide()
		queue_free()
	


func _on_trash_can_trash_can_interacted_with():
	show()
