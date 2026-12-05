extends CheckBox

var master_bus_index : int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	master_bus_index = AudioServer.get_bus_index("Master")
	button_pressed = AudioServer.is_bus_mute(master_bus_index) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



	 # Replace with function body.


func _on_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(master_bus_index, toggled_on) # Replace with function body.
