extends Control
@onready var timer_panel: Panel = $Panel

@onready var planter_1: HBoxContainer = $Panel/VBoxContainer/Planter_1
@onready var planter_2: HBoxContainer = $Panel/VBoxContainer/Planter_2
@onready var planter_3: HBoxContainer = $Panel/VBoxContainer/Planter_3
@onready var planter_4: HBoxContainer = $Panel/VBoxContainer/Planter_4


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#await planter_1.set_timer()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_pressed("timer"):
		open()
	elif Input.is_action_just_released("timer"):
		close()
		


func open():
	var tween := create_tween()
	
	show()
	tween.tween_property(timer_panel, "position", Vector2(1300.0, 38.0), 0.45)

func close():
	var tween := create_tween()
	
	tween.tween_property(timer_panel, "position", Vector2(1300.0, -285.0), 0.45)
	
	await tween.finished
	hide()
	
