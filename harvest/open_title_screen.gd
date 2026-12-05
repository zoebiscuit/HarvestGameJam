extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	Ui.support_bar.show()
	Ui.icon.show()
	Ui.icon_2.show()
	Ui.confidence_bar.show()
	Ui.item_menu.can_open = false
	Ui.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_title_screen_start() -> void:
	Ui.show()
	
	Ui.last_location = "start"
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
	
	Global.next_scene = "res://main.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)
