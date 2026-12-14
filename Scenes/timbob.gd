extends Node2D
# bench

signal Timbob_interacted_with

var has_interacted = false
var is_playing = false
@export var item_id: String = ""




@onready var timbobbutton = $timbob
@onready var sfx = $benchbreaksfx
@onready var sfxaswell = $Tadasfx
@onready var animation = $Timbobanimations


func _ready():

	
	
	animation.hide()
	animation.stop()
	





			
			
			
			
func _on_timbob_pressed():

	if is_playing:
		return

	is_playing = true

	print("You interacted with timbob")
	Timbob_interacted_with.emit()

	if not ProgressManager.has_completed(item_id):
		ProgressManager.complete_action(item_id)
		SignalManager.action_completed.emit()

	timbobbutton.hide()
	animation.show()
	sfx.play()
	animation.play("Fall down")
	await animation.animation_finished
	animation.play("get up")
	await animation.animation_finished
	sfxaswell.play()
	timbobbutton.show()

	is_playing = false
