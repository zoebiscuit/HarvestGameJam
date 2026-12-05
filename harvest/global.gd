extends Node

var highlight_material = preload("res://terrain/highlighted.tres")
var highlight_material_small = preload("res://terrain/highlighted_small.tres")
var point: Texture2D = preload("res://img/point.png")
var button_sfx: AudioStream = preload("res://SFX/Actions/Button_Pressed_09.ogg")
var button_sfx2: AudioStream = preload("res://SFX/Dialogue/Dialogue_Blip_02.ogg")
var audio_player := AudioStreamPlayer.new()

var next_scene : String 

##
#NOTE: CHECKS FOR PLAY SCENE STUFF!
var politician_cutscene := false

var bears_start := false
var bears_casual := false

var crab_start := false
var crab_casual := false

var frog_start := false
var frog_casual := false

var duck_start := false
var duck_casual := false

var kid_duck_start := false
var kid_duck_casual := false

var dog_start := false
var dog_casual := false


var grandpa_start_debrief := false
var grandpa_casual := false
var can_travel := false

var last_player_x : float 
var last_player_y : float 

var current_planter : int = 0
var planter_1_reap := false
var planter_2_reap := false
var planter_3_reap := false
var planter_4_reap := false

var planter_1_waiting := false
var planter_2_waiting := false
var planter_3_waiting := false
var planter_4_waiting := false
##

var loading_screen = preload("res://loading_screen.tscn")

func _ready() -> void:
	add_child(audio_player)
	audio_player.bus = &"SFX"
	
	for button: BaseButton in get_tree().get_nodes_in_group("normal_buttons"):
		button.pressed.connect(_on_group_button_pressed.bind(button))
		button.mouse_entered.connect(hover.bind(button))


func _on_group_button_pressed(button: BaseButton) -> void:
	audio_player.volume_db = -5.0
	audio_player.stream = button_sfx
	audio_player.play()

func hover(button: BaseButton):
	audio_player.volume_db = -15.5
	audio_player.stream = button_sfx2
	audio_player.play()
