extends Control

@onready var b: Control = $TextBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	await b.talk("?", "Everyone ready?")
	await b.talk("?", "[shake]Yeah!", "right")
	
	await get_tree().create_timer(1.0).timeout
	
	await b.talk("?", "No.", "right")
	await b.talk("?", "Who said that?")
	await b.talk("?", "...")
	await b.talk("?", "...Anywho,")
	
	await end_pic()
	
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
		
	Ui.last_location = "neighborhood_minigame"
	Global.next_scene = "res://credits.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)

func end_pic():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
