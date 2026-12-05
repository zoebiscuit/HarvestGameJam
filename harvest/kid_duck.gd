extends StaticBody2D

@export var player : CharacterBody2D
@export var player_remote : RemoteTransform2D
@export var remote : RemoteTransform2D
@export var camera : Camera2D

@onready var area_2d: Area2D = $Area2D
@onready var duck: Node2D = $SpeechBubble

var choice: int = 1

func _ready() -> void:
	player_remote.remote_path = camera.get_path()
	
	remote.update_position = false
	remote.remote_path = camera.get_path()

# Called when the node enters the scene tree for the first time.
func _unhandled_input(event: InputEvent) -> void:
	if area_2d.overlaps_body(player) and event.is_action_pressed("enter"):
		if !Global.kid_duck_start:
			start_conversation()
		elif Global.kid_duck_casual:
			random_convo()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_conversation():
	Ui.hide()
	Global.kid_duck_start = true
	player.can_move = false
	
	remote.update_position = true
	player_remote.update_position = false
	
	await duck.say("I like bugs.", "positive")
	await duck.say("Do you like bugs?", "positive")
	await duck.say("...", "")
	await duck.say("That's sad. Everyone should appreciate them.", "neutral")
	await duck.say("...", "")
	await duck.say("Oh, so you don't like them, but you appreciate them.", "neutral")
	await duck.say("That's a cool way to look at it, thanks!", "neutral")
	
	player.can_move = true
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	await get_tree().create_timer(1.0).timeout
	Global.kid_duck_casual = true
	
func random_convo():
	
	Ui.hide()
	player.can_move = false
	remote.update_position = true
	player_remote.update_position = false
	
	Global.kid_duck_casual = false
	
	match choice:
		1: 
			await duck.say("Bugs.", "neutral")
		2: 
			await duck.say("This is a horrid plot, but I'm still reading,", "neutral")
			await duck.say("I like the idea of the story, not so much the story itself.", "neutral")
		3: 
			await duck.say("[shake]What is the main character doing.", "angry")
	
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	if choice > 2:
		choice = 1
	else:
		choice =1
	
	player.can_move = true
	await get_tree().create_timer(1.0).timeout
	Global.kid_duck_casual = true
