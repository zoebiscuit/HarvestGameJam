extends Control
@onready var header: RichTextLabel = $Panel/MarginContainer/VBoxContainer/Header
@onready var body: RichTextLabel = $Panel/MarginContainer/VBoxContainer/Body
@onready var panel: Panel = $Panel
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $Panel/AudioStreamPlayer2D

signal advance

func _ready() -> void:
	hide()
	#await talk("Jimmy", "Want free money???")
	#await talk("Tom", "[shake]No.")


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("enter"): advance.emit()

func talk(name: String, message: String, align="left"):
	
	if align == "right": panel.position = Vector2(1065.0, 774.0)
	elif align == "left": panel.position = Vector2(117.0, 774.0)
	
	show()
	audio_stream_player_2d.play()
	header.text = name
	body.visible_ratio = 0.0
	
	body.text = message
	
	var tween_in := create_tween()
	tween_in.tween_property(body, "visible_ratio", 1.0, 0.5)
	await tween_in.finished
	await advance
	
	var tween_out := create_tween()
	tween_out.tween_property(body, "visible_ratio", 0.0, 0.1)
	await tween_out.finished
	
	hide()
	body.text = ""
	
	return
	
