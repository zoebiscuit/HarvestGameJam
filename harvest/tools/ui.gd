extends CanvasLayer
@onready var fade_animation: AnimationPlayer = $FadeColor/AnimationPlayer
@onready var window: Control = $Window
@onready var window_header = $Window/MarginContainer/Panel/MarginContainer/VBoxContainer/Header
@onready var window_text = $Window/MarginContainer/Panel/MarginContainer/VBoxContainer/MarginContainer/RichTextLabel2
@onready var window_sfx: AudioStreamPlayer = $Window/AudioStreamPlayer
@onready var timer: Control = $Timer

@onready var item_menu = $ItemMenu

@onready var support_bar = $SupportBar
@onready var confidence_bar = $ConfidenceBar

var support : float = 0.0
var confidence : float = 100.0

var currently_teleporting : bool = false
var last_location : String = "start"

signal advance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	window.hide()
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	confidence_bar.value = confidence
	support_bar.value = support
	
	
func lose_confidence(amount : float):
	confidence -= amount
	
	if confidence <= 0:
		dead()
	
	return
	
func lose_support(amount : float):
	
	if support - amount <= 0:
		support = 0
	else:
		support -= amount
	
	return

func add_support(amount : float):
	
	if support + amount >= 100:
		support = 100
	else:
		support += amount
	
	return

func dead():
	pass # killed screen :(

func show_window(message: String):
	window.show()
	window_sfx.play()
	
	match message:
		"Lack Produce":
			window_header.text = "[wave]You can't sell produce if you don't have any!"
			window_text.text = "Go back to the farm and grow some crops so you can sell them door-to-door!!"
		"Lack Grandpa":
			window_header.text = "[wave]You need to talk to your grandfather!"
			window_text.text = "Go back to the house and see why he called you! It's rare he ever calls on anyone for help so this must be serious!"
		"Lack Timer":
			window_header.text = "[wave]Wait until the timer is finished!!"
			window_text.text = "Hold Q to view timers for each planter. When they're finished, interact again for fresh produce!"
	await advance
	window.hide()
	return


func close_window() -> void:
	window.hide()
	window_header.text = ""
	window_text.text = ""
	advance.emit()
