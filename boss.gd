extends Area2D
signal grabbed
signal kicked
@onready var grab: Area2D = $animation/grab

@onready var animation: AnimatedSprite2D = $animation
@onready var grab_pos: Marker2D = $animation/grab_pos
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var grab_timer: Timer = $grab_timer
@onready var player := get_node("/root/Game/Player")
@onready var bomb_timer: Timer = $bomb_timer
@onready var kick_area: Area2D = $animation/kick_area
@onready var grab_timer_2: Timer = $grab_timer_2
@onready var timer_2: Timer = $"../Timer2"

@onready var kick_pos: Marker2D = $animation/kick_Pos

@onready var kick_timer: Timer = $kick_timer

const BOMB = preload("uid://dfyycir3ojccv")
var once_3 = true
var foostep = false
var once = true
var signaled = false
var once_2 = false
var signaled_kick = false
var kick_once = true
var foot_once = false
var grab_finished = true
var kick_failed = false
var kick = true
var grab_done = false
var grabs = true
var knock = false
var time = false

func _ready():
	grab.area_entered.connect(grab_player)
	kick_area.area_entered.connect(kick_player)
	bomb_timer.timeout.connect(func():
		time = true
		footstep()
		)
	kick_timer.timeout.connect(func():
		kick = true
		)
	grab_timer.timeout.connect(func():
		grab_finished = true
		player.set_physics_process(true)
		)
	grab_timer_2.timeout.connect(func ():
		grabs = false
		)
func _process(delta: float) -> void:
	
	print(player)
	if signaled_kick == false and foot_once == false and  knock == false and grab_finished == true and time == false and player:
		var player_pos_x = global_position.x - player.global_position.x
		if player_pos_x >= 100:
			global_position.x -= 100 * delta
			animation.play("walk")
			animation.scale.x = 0.28
		elif player_pos_x < -100:
			global_position.x += 100 * delta
			animation.play("walk")
			animation.scale.x = -0.28
		else:
			pass
	if once == true and signaled == true:
		grabbed.emit()
		once = false
		signaled = false
	
	if once_2 == true and signaled_kick == true:
		kicked.emit()
		kick_failed = false
		signaled_kick = false
		once_2 = false
	if animation.animation == "footstep" and animation.frame == 6:
		audio_stream_player_2d.play()
	if animation.animation == "footstep" and animation.frame == 6:
		foostep = false
	if animation.animation == "kick" and animation.frame == 8 and kick_once == true:
		kick = false
		kick_failed = false
		animation.play("idle")
		knock = false
		kick_once = false

	if animation.animation == "footstep" and animation.frame == 7 and foot_once == true:
		planes()
		time = false
		
		kick = true
		foostep = false
		foot_once = false
	if animation.animation == "grab" and animation.frame == 4 and grab_done == true:
		grab_done = false
		
	if timer_2.time_left <= 30 and once_3 == true:
		bomb_timer.wait_time = 6
		once = false
	if globals.boss_health <= 0:
		get_tree().change_scene_to_file("res://game_complete.tscn")
		
func grab_player(area):
	if area.is_in_group("player") and grabs == true and foostep == false:
		grab_finished= false
		kick = false
		grab_done = true
		grab_timer.start()
		once=true
		signaled=true	
		animation.play("grab")
		var parent = area.get_parent()
		parent.global_position = grab_pos.global_position
		grab_timer_2.start()
		parent.animation.play("idle")
		globals.health -= 20
		grabs = false
		parent.set_physics_process(false)
		

func kick_player(area):
	if area.is_in_group("player")  and kick_failed == false and kick == true and foostep == false:
		
		kick_once = true
		once_2 = true
		signaled_kick = true
		animation.play("kick")
		var parent = area.get_parent()
		parent.global_position = kick_pos.global_position
		parent.set_physics_process(false)
		globals.health -= 20
		kick_timer.start()
		knock = true
		
		kick = false
		

func footstep():
	if knock == false and grab_finished == true:
		foostep = true
		foot_once = true
		kick = false

		animation.play("footstep")
			
	
func planes():
	for i in range(4):
		var bomb_ins =BOMB.instantiate()
		self.add_child(bomb_ins)
		bomb_ins.global_position = Vector2(randf_range(-30,930),randf_range(100,-200))

		
