extends Node2D
@onready var boat: AnimationPlayer = $Boat/AnimationPlayer
@onready var animation_player: AnimationPlayer = $"../CanvasLayer/AnimationPlayer"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	await boat.animation_finished
	animation_player.play("close")
	
	
	await get_tree().create_timer(7.0).timeout
	get_tree().quit()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
