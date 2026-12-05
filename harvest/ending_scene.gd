extends Control

@onready var b: Control = $TextBox
@onready var animation_player: AnimationPlayer = $TextureRect/AnimationPlayer
@onready var ohhyeah: AudioStreamPlayer = $OHHYEAH

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	Ui.fade_black()
	await b.talk("You", "Everyone ready?")
	await b.talk("?", "[shake]Yeah!", "right")
	
	await get_tree().create_timer(1.0).timeout
	
	await b.talk("?", "No.", "right")
	await b.talk("You", "Who said that?")
	await b.talk("You", "...")
	await b.talk("You", "...Anywho,")
	
	await end_pic()
	ohhyeah.play()
	await b.talk("You", "We've got something to say to you!")
	
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
		
	Ui.last_location = "neighborhood_minigame"
	Global.next_scene = "res://credits.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)

func end_pic():
	animation_player.play("fade")
	await animation_player.animation_finished
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
