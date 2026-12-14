extends TextureButton
#Test item


@onready var dialogue1 = $"../Firemandialogue1"
@onready var dialogue2 = $"../Firemandialogue2"
@onready var dialogue3 = $"../Firemandialogue3"
@onready var dialogue4 = $"../Firemandialogue4"
@onready var dialogue5 = $"../Firemandialogue5"
@onready var shockedsprite = $"../Firemanshockedsprite"
@onready var button = $"."
var fireman_has_ticket = false
@export var item_id: String = ""







func _ready():
	
	dialogue1.hide()
	dialogue2.hide()
	dialogue3.hide()
	dialogue4.hide()
	dialogue5.hide()
	shockedsprite.hide()
	
	
	if ProgressManager.has_completed(item_id):
		queue_free()


func _on_pressed():
	
	var inventory = get_tree().get_first_node_in_group("inventory_manager")
	
	if inventory.has_item("Ticket"):
		
		print("You gave the fire man the ticket")
		SignalManager.action_completed.emit()
		inventory.remove_item("Ticket")
		fireman_has_ticket = true
		button.hide()
		shockedsprite.show()
		dialogue4.show()
		await get_tree().create_timer(3).timeout
		dialogue4.hide()
		dialogue5.show()
		await get_tree().create_timer(3).timeout
		dialogue5.hide()
		button.queue_free()
		shockedsprite.hide()
		ProgressManager.complete_action(item_id)


	else:
		
		dialogue1.show()
		await get_tree().create_timer(3).timeout
		dialogue1.hide()
		dialogue2.show()
		await get_tree().create_timer(3).timeout
		dialogue2.hide()
		dialogue3.show()
		await get_tree().create_timer(3).timeout
		dialogue3.hide()
	
	
		
