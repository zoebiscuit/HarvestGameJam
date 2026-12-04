extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
