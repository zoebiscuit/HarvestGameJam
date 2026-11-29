extends StaticBody2D

@export var player : CharacterBody2D
@export var player_remote : RemoteTransform2D
@export var remote : RemoteTransform2D
@export var camera : Camera2D

@onready var area_2d: Area2D = $Area2D
@onready var dog: Node2D = $SpeechBubble

var choice: int = 1

func _ready() -> void:
	player_remote.remote_path = camera.get_path()
	
	remote.update_position = false
	remote.remote_path = camera.get_path()

# Called when the node enters the scene tree for the first time.
func _unhandled_input(event: InputEvent) -> void:
	if area_2d.overlaps_body(player) and event.is_action_pressed("enter"):
		if !Global.dog_start:
			start_conversation()
		elif Global.dog_casual:
			random_convo()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_conversation():
	Ui.hide()
	Global.dog_start = true
	player.can_move = false
	
	remote.update_position = true
	player_remote.update_position = false
	
	await dog.say("[tornado]LAH LAH LAH LAH LAHHHHHHHHH!", "positive")
	await dog.say("[tornado]LAH LAHHHHHHHHH!", "positive")
	await dog.say("...", "")
	await dog.say("Were you drawn to my singing?", "positive")
	await dog.say("Don't answer that. I know you were.", "positive")
	await dog.say("Singing is my only talent.", "positive")
	await dog.say("Along with fashion, socializing, boys, and...", "positive")
	await dog.say("Anywho,", "positive")
	await dog.say("It's nice to meet you. Whoever you are.", "positive")
	await dog.say("Do you want anything?", "positive")
	await dog.say("[wave]...", "positive")
	await dog.say("[wave]WOW!", "positive")
	await dog.say("That punk is your grandfather! I see the resemblance.", "negative")
	await dog.say("He's so RUDE. Sorry you have to deal with that.", "angry")
	await dog.say("...", "")
	await dog.say("Well, sorry. Yeah, that was rude of me.", "neutral")
	await dog.say("Whatever he does isn't your fault,", "positive")
	await dog.say("...", "")
	await dog.say("Yeah I remember the Don talking about that DATA CENTER.", "neutral")
	await dog.say("I'm just happy he's bringing more tech to the island.", "neutral")
	await dog.say("Where would I be without my music and camera?", "neutral")
	await dog.say("I personally don't have enough insight into myself to answer that.", "neutral")
	await dog.say("...", "neutral")
	await dog.say("Welp, you seem nice, but I don't think I'll support him.", "neutral")
	
	player.can_move = true
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	await get_tree().create_timer(1.0).timeout
	Global.dog_casual = true
	
func random_convo():
	
	Ui.hide()
	player.can_move = false
	remote.update_position = true
	player_remote.update_position = false
	
	Global.dog_casual = false
	
	match choice:
		1: 
			await dog.say("[tornado]LAH LAH LAH LAH LAHHHHHHHHH!", "positive")
		2: 
			await dog.say("When your great great granddad lost his spouse, I went over to cheer him up.", "angry")
			await dog.say("He's not a big fan of loud music.", "angry")
			await dog.say("Or people in general.", "angry")
		3: 
			await dog.say("I've been watching more shows lately.", "neutral")
			await dog.say("Thanks to Donovan, I can binge as much as I want!", "positive")
	
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	if choice > 2:
		choice = 1
	else:
		choice += 1
	
	player.can_move = true
	await get_tree().create_timer(1.0).timeout
	Global.dog_casual = true
