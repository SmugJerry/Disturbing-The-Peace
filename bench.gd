extends Node2D
# bench

signal bench_interacted_with

var has_interacted = false
var is_playing = false
@export var item_id: String = ""


@onready var brokenbench = $Brokenbench
@onready var benchnormal = $Benchnormal
@onready var benchbutton = $Bench
@onready var benchfix = $Benchfixing
@onready var sfx = $benchbreaksfx
@onready var sfxaswell = $Tadasfx
@onready var animation = $Benchfixing


func _ready():

	
	
	
	brokenbench.hide()
	benchfix.hide()

	benchnormal.show()
	benchbutton.show()

	animation.stop()
	





			
			
			
			
func _on_bench_pressed():

	if is_playing:
		return

	is_playing = true

	print("You interacted with the bench")
	bench_interacted_with.emit()

	if not ProgressManager.has_completed(item_id):
		ProgressManager.complete_action(item_id)
		SignalManager.action_completed.emit()

	benchbutton.hide()
	benchnormal.hide()

	brokenbench.show()
	sfx.play()

	await get_tree().create_timer(2).timeout

	brokenbench.hide()
	benchfix.show()

	animation.play("fixing")
	await animation.animation_finished

	benchfix.hide()
	sfxaswell.play()

	benchbutton.show()
	benchnormal.show()

	is_playing = false
