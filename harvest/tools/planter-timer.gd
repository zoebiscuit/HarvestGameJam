extends HBoxContainer
@onready var label: RichTextLabel = $Label
@onready var timer: RichTextLabel = $Timer
@onready var animation: AnimationPlayer = $AnimationPlayer

@export var num := 1

signal timer_finished
signal interacted_with_planter

func _ready() -> void:
	timer.text = "2:00"

func _process(delta: float) -> void:
	pass

func set_timer():
	animation.play("normal")
	var time: int = 120
	
	while time > 0:
		await get_tree().create_timer(1.0).timeout
		time -= 1
		
		var minutes = floor(time / 60)
		var seconds = int(time) % 60
		timer.text = "%0d:%02d" % [minutes, seconds]
		
	timer_finished.emit()
	var prop_name = "planter_" + str(num) + "_reap"
	var prop_name_waiting = "planter_" + str(num) + "_waiting"
	
	Global.set(prop_name, true)
	Global.set(prop_name_waiting, false)
	
	animation.play("flashing")
	await interacted_with_planter
	timer.text = "2:00"
	animation.play("normal")
	
