extends Control
@onready var animation_player: AnimationPlayer = $Node2D/AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	animation_player.play("fade")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
		
	Ui.last_location = "win"
	Global.next_scene = "res://ending_scene.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)
