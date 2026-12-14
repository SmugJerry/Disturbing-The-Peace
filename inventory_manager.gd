extends Node2D



var inventory = [null, null, null, null, null]



#Adds items
func add_item(item_name):
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item_name
			print(inventory)
			return true

	return false



#Removes items
func remove_item(item_name: String) -> bool:
	var index = inventory.find(item_name)

	if index != -1:
		inventory[index] = null
		print(inventory)
		return true

	return false


#Has item ig
func has_item(item_name: String) -> bool:
	return inventory.has(item_name)
	
	
	
	
func reset_inventory():
	inventory.fill(null)
