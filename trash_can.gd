extends Node2D
# Trash can

signal trash_can_interacted_with

var has_interacted = false
@export var item_id: String = ""


@onready var deadsprite = $Trashcandead
@onready var trashcannormal = $Trashcanspritectr11
@onready var trashbutton = $"Trash can"
@onready var sfx = $Trashcanfallingsfx

func _ready():
	if not ProgressManager.has_completed(item_id):
		deadsprite.hide()
		
	if ProgressManager.has_completed(item_id):
		trashbutton.hide()
		trashcannormal.hide()
		# Apply whatever changed appearance/state is appropriate.
	

func _on_trash_can_pressed():

	if not ProgressManager.has_completed(item_id):

		print("You interacted with the trash can")
		trash_can_interacted_with.emit()
		ProgressManager.complete_action(item_id)
		deadsprite.show()
		trashbutton.hide()
		trashcannormal.hide()
		SignalManager.action_completed.emit()
		sfx.play()
		
	else:
		print("Already interacted with!")
