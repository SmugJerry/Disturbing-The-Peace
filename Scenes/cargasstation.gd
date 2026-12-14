extends Node2D
# bench

signal car_interacted_with

var has_interacted = false
var is_playing = false
@export var item_id: String = ""




@onready var carbutton = $carbutton
@onready var sfx = $benchbreaksfx
@onready var sfxaswell = $Tadasfx
@onready var animation = $Caranimation


func _ready():
	
	animation.hide()
	animation.stop()
	





			
			
			
			
func _on_carbutton_pressed():

	if is_playing:
		return

	is_playing = true

	print("You interacted with car")
	car_interacted_with.emit()

	if not ProgressManager.has_completed(item_id):
		ProgressManager.complete_action(item_id)
		SignalManager.action_completed.emit()

	carbutton.hide()
	animation.show()
	sfx.play()
	animation.play("Car kick")
	await animation.animation_finished
	animation.play("car return")
	await animation.animation_finished
	sfxaswell.play()
	carbutton.show()
	animation.hide()

	is_playing = false
