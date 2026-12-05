extends Control

@onready var _hole = load("res://minigames/hole.tscn")
@onready var _seeds = load("res://minigames/seeds.tscn")

@onready var shovel: Node2D = $Shovel
@onready var seeds_holder: Node2D = $Seeds
@onready var watering_can: Node2D = $WateringCan
@onready var cpu_particles_2d: CPUParticles2D = $WateringCan/CPUParticles2D

@onready var dig_sfx: AudioStreamPlayer2D = $Shovel/dig_sfx
@onready var seed_sfx: AudioStreamPlayer2D = $Seeds/seed_sfx
@onready var watering_sfx: AudioStreamPlayer2D = $WateringCan/watering_sfx


@onready var target_1: Area2D = $Target_1/Area2D
@onready var target_2: Area2D = $Target_2/Area2D
@onready var target_3: Area2D = $Target_3/Area2D
@onready var target_4: Area2D = $Target_4/Area2D

@onready var targets: Array[Area2D] = [target_1, target_2, target_3, target_4]

var grading : bool = false
var watering : bool = false
var actual_count : int = 0
var fail : bool = false
var can_advance : bool = false

signal all_watered
signal advance

func _ready() -> void:
	Ui.item_menu.can_open = false
	Ui.show()
	
	seeds_holder.hide()
	watering_can.hide()
	
	Ui.fade_animation.play("fade_out")
	await Ui.fade_animation.animation_finished
	
	# digging
	while actual_count < 4:
		await shovel_trial(max((4.0 - actual_count) / 3.0, 1.0))
		dig_sfx.play()
		
	for target_area in targets:
		target_area.occupied = false
	
	# planting
	for option in Ui.item_menu.selection_wheel.options:
		if option.name == "Seeds":
			var trials_left: int = min(option.count, actual_count)
			var speed: float = 1.0 * trials_left
			
			while trials_left > 0:
				await seed_trial(max(speed, 0.4))
				
				if not fail:
					trials_left -= 1
					speed -= 1.0
					option.count -= 1
					print("Trial seeds left: ", trials_left)
				else:
					fail = false #
			
			print("Actual amount in inventory: ", option.count)
	
	#watering
	await water_plants()
	
	match Global.current_planter:
		1: Ui.timer.planter_1.set_timer() # NOTE: SET THE TIMER!!!
		2: Ui.timer.planter_2.set_timer() # NOTE: SET THE TIMER!!!
		3: Ui.timer.planter_3.set_timer() # NOTE: SET THE TIMER!!!
		4: Ui.timer.planter_4.set_timer() # NOTE: SET THE TIMER!!!
	
	Ui.fade_animation.play("fade_in")
	await Ui.fade_animation.animation_finished
		
	Ui.last_location = "farming_minigame"
	Global.next_scene = "res://main.tscn"
	get_tree().change_scene_to_packed(Global.loading_screen)

var count_water : int = 0

func _process(delta: float) -> void:
	
	if count_water < 450:
		if watering:
			
			
			
			watering_can.global_position = get_global_mouse_position()
			
			if Input.is_action_pressed("click"):
				if !watering_sfx.playing:
					watering_sfx.play()
					
				await watering_animation("in")
				cpu_particles_2d.emitting = true
				
				count_water += 1
				
			elif Input.is_action_just_released("click"):
				watering_sfx.stop()
				await watering_animation("out")
				cpu_particles_2d.emitting = false
				
				count_water = 0 
	else:
		all_watered.emit()
		
	
	
	if can_advance and Input.is_action_just_pressed("enter"):
		can_advance = false
		advance.emit()
		
	
## SHOVEL
## TRIAL

func shovel_trial(speed: float):
	var tween: Tween = create_tween()
	
	shovel.show()
	shovel.position = Vector2(170.0, 294.0)
	
	tween.set_loops()
	tween.tween_property(shovel, "global_position", Vector2(1725.0, 294.0), speed)
	tween.tween_property(shovel, "global_position", Vector2(170.0, 294.0), speed)
	
	can_advance = true
	await advance
	tween.kill()
	
	await dig()
	
func dig():
	var hole = _hole.instantiate()
	var tween_2: Tween = create_tween()
	
	var shovel_x = shovel.position.x
	
	tween_2.tween_property(shovel, "global_position", Vector2(shovel_x, 775.0), 0.75)
	await tween_2.finished
	
	add_child(hole)
	#change
	hole.hide()
	shovel.hide()
	hole.global_position = Vector2(shovel_x, 980.0)
	
	grading = true
	await grade(hole, hole.area, true)
	
	if fail: 
		fail = false
		hole.queue_free()

func grade(spawned: Node2D, area: Area2D, is_digging: bool = false):
	if !grading: 
		return
	
	var dropped_on_target : bool = false
		
	await get_tree().physics_frame
	await get_tree().physics_frame
	
	spawned.show()
	
	for target_area in targets:
		if target_area.overlaps_area(area):
			dropped_on_target = true
			
			if target_area.occupied: 
				dig_fail()
				return
			
			target_area.occupied = true
			spawned.global_position = target_area.global_position
			if is_digging:
				actual_count += 1
			grading = false
			return
	
	if not dropped_on_target:
		dig_fail()
			
func dig_fail():
	Ui.lose_confidence(10)
	fail = true
	grading = false
	print("fail")

## SEED
## TRIAL

func seed_trial(speed):
	var tween: Tween = create_tween()
	
	seeds_holder.show()
	seeds_holder.position = Vector2(170.0, 294.0)
	
	tween.set_loops()
	tween.tween_property(seeds_holder, "global_position", Vector2(1725.0, 294.0), speed)
	tween.tween_property(seeds_holder, "global_position", Vector2(170.0, 294.0), speed)
	
	can_advance = true
	await advance
	tween.kill()
	
	await drop_seeds()
	
func drop_seeds():
	var seeds = _seeds.instantiate()
	var tween_2: Tween = create_tween()
	
	var seeds_holder_x = seeds_holder.position.x
	
	tween_2.tween_property(seeds_holder, "global_position", Vector2(seeds_holder_x, 775.0), 0.75)
	await tween_2.finished
	seed_sfx.play()
	
	add_child(seeds)
	
	seeds.hide()
	seeds_holder.hide() 
	seeds.global_position = Vector2(seeds_holder_x, 980.0)
	
	grading = true
	await grade(seeds, seeds.area, false)
	
	if fail: 
		seeds.queue_free() 

##  WATER
##  TRIAL

func water_plants():
	watering_can.show()
	watering = true
	
	await all_watered
	
	await all_watered
	watering_can.hide()
	
	return

func watering_animation(match_value):
	var watering_tween := create_tween()
	match match_value:
		"in": watering_tween.tween_property(watering_can, "rotation_degrees", 25.5, 0.5)
		"out": watering_tween.tween_property(watering_can, "rotation_degrees", 0.0, 0.5)
	await watering_tween.finished
	
		
	
		
	
	
	
	
	
