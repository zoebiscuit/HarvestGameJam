extends StaticBody2D
@onready var area_2d: Area2D = $Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var success: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var no_access: AudioStreamPlayer2D = $AudioStreamPlayer2D2

@export var player : CharacterBody2D
@export var number : int

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	if area_2d.overlaps_body(player):
		
		sprite_2d.material = Global.highlight_material
		
		if Input.is_action_just_pressed("enter"):
			
			var planter_num = "planter_" + str(number)
			var prop_name = "planter_" + str(number) + "_reap"
			var prop_name_waiting = "planter_" + str(number) + "_waiting"
			
			
			
			if Global.get(prop_name_waiting):
				no_access.play()
				await Ui.show_window("Lack Timer")
				return
			
			elif Global.get(prop_name):
				await reap()
				Global.set(prop_name, false)
				Ui.timer.get(planter_num).interacted_with_planter.emit()
				#Ui.timer.planter_num.interacted_with_planter.emit()
				return
				
			for option in Ui.item_menu.selection_wheel.options:
				if option.name == "Seeds":
					if option.count < 4:
						no_access.play()
						# TODO not enoguh seeds panel
						return
			
			if not Global.grandpa_start_debrief and not Ui.currently_teleporting:
				player.can_move = false
				
				await Ui.show_window("Lack Grandpa")
				
				player.can_move = true
				return
				
			Ui.fade_animation.play("fade_in")
			await Ui.fade_animation.animation_finished
			
			Global.current_planter = number
			Global.set(prop_name_waiting, true)
			
			Global.last_player_x = player.position.x
			Global.last_player_y = player.position.y
			
			Ui.last_location = "farming_minigame"
			Global.next_scene = "res://minigame_planting_2.tscn"
			get_tree().change_scene_to_packed(Global.loading_screen)
			#get_tree().change_scene_to_file("res://minigame_planting.tscn")
		
	else: 
		sprite_2d.material = null

func reap():
	for option in Ui.item_menu.selection_wheel.options:
		if option.name == "Produce":
			option.count += 4
			success.play()
	return
