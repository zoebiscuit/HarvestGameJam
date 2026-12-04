extends StaticBody2D
@onready var snoring: AudioStreamPlayer2D = $Snoring
@onready var speech_bubble: Node2D = $SpeechBubble
@onready var area_2d: Area2D = $Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var player : CharacterBody2D
@export var player_remote : RemoteTransform2D
@export var remote : RemoteTransform2D
@export var camera : Camera2D

func _unhandled_input(event: InputEvent) -> void:
	if area_2d.overlaps_body(player):
		
		if !Global.grandpa_start_debrief and event.is_action_pressed("enter"):
			start_conversation()
		elif Global.grandpa_casual and event.is_action_pressed("enter"):
			random_convo()

var choice: int = 1

func _ready() -> void:
	snoring.play()
	player_remote.remote_path = camera.get_path()
	
	remote.update_position = false
	remote.remote_path = camera.get_path()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_conversation():
	Ui.hide()
	
	Global.grandpa_start_debrief = true
	snoring.stop()
	
	player.can_move = false
	
	remote.update_position = true
	player_remote.update_position = false
	
	await speech_bubble.say("mmmmmm...", "neutral")
	await speech_bubble.say("mmmmmmHM...!", "neutral")
	await speech_bubble.say("Who is it!?", "angry")
	await speech_bubble.say("Oh. It's my amazing grandchild!", "positive")
	await speech_bubble.say("I'm in dire need of your help!", "positive")
	await speech_bubble.say("You must've read my letter.", "positive")
	await speech_bubble.say("An [shake]EVIL[/shake] man has entered the island,", "neutral")
	await speech_bubble.say("and has made my garden loose customers.", "negative")
	await speech_bubble.say("Anyone can tell just by looking...", "negative")
	await speech_bubble.say("...but your old great great grandpa has been sickly these past months.", "negative")
	await speech_bubble.say("My garden hasn't boded well because of that,", "neutral")
	await speech_bubble.say("and I've become maybe too weak to take care of it alone.", "neutral")
	await speech_bubble.say("We need to bring back the vitality of this garden!", "positive")
	await speech_bubble.say("Here, I'll give you seeds to-", "neutral")
	await speech_bubble.say("...", "")
	await speech_bubble.say("What? You have seeds already?", "neutral")
	await speech_bubble.say("WOW!", "positive")
	await speech_bubble.say("I've never seen seeds quite like these before.", "neutral")
	await speech_bubble.say("This might be just the thing to bounce back my garden!", "positive")
	await speech_bubble.say("To plant them, walk up to a planter and PRESS ENTER.", "neutral")
	await speech_bubble.say("[wave]If you need more help, visit the HELP TAB in the PAUSE MENU's SETTINGS.", "neutral")
	await speech_bubble.say("[shake]I had to find that out the hard way.", "negative")
	
	
	player.can_move = true
	remote.update_position = false
	player_remote.update_position = true
	
	## first time its shown
	Ui.show() 
	Global.can_travel = true
	##
	
	await get_tree().create_timer(1.0).timeout
	Global.grandpa_casual = true
	
func random_convo():
	snoring.stop()
	
	Ui.hide()
	player.can_move = false
	remote.update_position = true
	player_remote.update_position = false
	
	Global.grandpa_casual = false
	
	match choice:
		1: 
			await speech_bubble.say("You're a gift the ocean has brought to me, sprout.", "positive")
		2: 
			await speech_bubble.say("I really hope you can help me.", "neutral")
			await speech_bubble.say("I've been having a lot of trouble lately.", "neutral")
		3: 
			await speech_bubble.say("[shake]What is the main character doing.", "angry")
	
	remote.update_position = false
	player_remote.update_position = true
	Ui.show()
	
	if choice > 2:
		choice = 1
	else:
		choice += 1
	
	player.can_move = true
	await get_tree().create_timer(1.0).timeout
	Global.grandpa_casual = true
	snoring.play()
