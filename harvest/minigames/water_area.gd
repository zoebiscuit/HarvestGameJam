extends Area2D

@export var watering := false

var is_hovering: bool = false
var hover_time: float = 0.0
var last_second: int = 0
var is_done: bool = false

signal watered_complete

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

func _process(delta: float) -> void:
	if watering and is_hovering and not is_done:
		hover_time += delta
		
		var current_second := int(hover_time)
		if current_second > last_second:
			last_second = current_second
		
		if hover_time >= 5.0:
			is_done = true
			watering = false
			print("Done!")
			watered_complete.emit()

func _on_mouse_entered() -> void:
	is_hovering = true

func _on_mouse_exited() -> void:
	is_hovering = false
