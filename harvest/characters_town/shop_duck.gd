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
		if !Global.duck_start:
			start_conversation()
		elif Global.duck_casual:
			random_convo()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_conversation():
	Ui.hide()
	Global.duck_start = true
	player.can_move = false
	
	remote.update_position = true
	player_remote.update_position = false
	
	await duck.say("HEY kiddo!", "positive")
	await duck.say("Where's your parents?", "positive")
	await duck.say("[wave]...", "positive")
	await duck.say("Oh.", "negative")
	await duck.say("Sorry. You're older than I thought.", "neutral")
	await duck.say("You need something from my shop?", "neutral")
	await duck.say("(to make up for that mishap)", "neutral")
	await duck.say("...", "neutral")
	await duck.say("You don't need anything? Alright.", "neutral")
	await duck.say("Looking at you, aren't you related to that older man?", "neutral")
	await duck.say("The man over to the west?", "neutral")
	await duck.say("...", "neutral")
	await duck.say("DATA CENTER?!", "negative")
	await duck.say("Oh that's terrible!", "negative")
	await duck.say("You guys can't be very stable.", "neutral")
	await duck.say("I'm lucky to still be supported by the food imports for my shop.", "neutral")
	await duck.say("It's no wonder he hasnt made it far with the townspeople though.", "neutral")
	await duck.say("Your great great grandfather is a piece of work.", "neutral")
	await duck.say("His wife died maybe 6 months ago, and she was the sociable one.", "neutral")
	await duck.say("People have tried going over to help him, he doesn't want any.", "neutral")
	await duck.say("Listen, when you get old, rely on others and build a community.", "neutral")
	await duck.say("Then they'll come support you.", "neutral")
	await duck.say("Come to me when you need anything,", "neutral")
	await duck.say("I'm always free, and I'm usually just watching my kid.", "neutral")
	
	player.can_move = true
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	await get_tree().create_timer(1.0).timeout
	Global.duck_casual = true
	
func random_convo():
	
	Ui.hide()
	player.can_move = false
	remote.update_position = true
	player_remote.update_position = false
	
	Global.duck_casual = false
	
	match choice:
		1: 
			await duck.say("mm mmm mmmmm...", "neutral")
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
		choice += 1
	
	player.can_move = true
	await get_tree().create_timer(1.0).timeout
	Global.duck_casual = true
