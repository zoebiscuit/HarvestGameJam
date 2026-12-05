extends Control
@onready var letter: Control = $Letter
@onready var text: Control = $Text
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var next: Button = $Text/Start


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	letter.show()
	text.hide()
	next.hide()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	animation_player.play("fade")
	await animation_player.animation_finished
	
	next.show()
	

func _on_start_pressed() -> void:
	Ui.support_bar.hide()
	Ui.icon.hide()
	Ui.icon_2.hide()
	Ui.confidence_bar.hide()
	Ui.item_menu.can_open = false
	
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
	
	Global.next_scene = "res://title_screen_play_scene.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)
