extends CharacterBody2D
@onready var animation: AnimatedSprite2D = $Player
@onready var timer: Timer = $Timer
@onready var area: CollisionShape2D = $Area2D/CollisionShape2D
@onready var boss = get_node("/root/Game/Boss")
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

var burning = false
enum STATE {
	FLOOR,
	JUMP,
	FALL,
	CROUCH,
	CHOKING,
	KICK_FALL,
	BURN,
}
var jump_velocity = -400
var active_state := STATE.FLOOR
var jump_bool = true
var walking_speed = 550
var walking_fall = 230
var once = true
var kicK_fall = false
func _ready() -> void:
	if boss:
		boss.grabbed.connect(switch_state.bind(STATE.CHOKING))
		boss.kicked.connect(func():
			animation.play("fall_from_kick")
			audio_stream_player_2d.stop()
			animation.animation_finished.connect(func():
				set_physics_process(true)
				)
			)
func _physics_process(delta: float) -> void:
	if globals.health <= 0:
		get_tree().change_scene_to_file("res://died.tscn")
	var direction = Input.get_axis("move_left","move_right")
	
	if direction == 0:
		velocity.x = 0
	match active_state:
		STATE.FLOOR:
			if burning == true and direction == 0:
				switch_state(STATE.BURN)
			kicK_fall = false
			if once == false:
				area.scale = Vector2(1,1)
				area.position.y -= 40
				once = true
			velocity.x = walking_speed * direction 
			velocity.y = 0
			if direction:
				
				animation.play("running")
				if direction > 0:
					animation.flip_h = false
				if direction < 0:
					animation.flip_h = true
			
			else:
				animation.play('idle')
			if animation.animation == "running" and not audio_stream_player_2d.playing:
				audio_stream_player_2d.play()
			if not animation.animation == "running":
				audio_stream_player_2d.stop()
			if globals.choke == true:
				switch_state(STATE.CHOKING)
			if Input.is_action_just_pressed("jump"):
				timer.stop()
				jump_velocity = -400
				switch_state(STATE.JUMP)
			if not is_on_floor():
				switch_state(STATE.FALL)
			if Input.is_action_just_pressed("crouch"):
				switch_state(STATE.CROUCH)
			
		STATE.JUMP:
			audio_stream_player_2d.stop()
			velocity.x = 0
			if animation.animation == "jump":
				if Input.is_action_just_released("jump"):
					velocity.y = jump_velocity
					switch_state(STATE.FALL)
					
				else:
					direction = 0
					if timer.is_stopped():
						timer.start()
						
					timer.timeout.connect(func():
						jump_velocity = -650
						)



			
		STATE.FALL:
			audio_stream_player_2d.stop()
			velocity.x = walking_fall * direction
			velocity.y += 1000 * delta
			if is_on_floor():
				switch_state(STATE.FLOOR)
			
		STATE.CROUCH:
			audio_stream_player_2d.stop()
			area.scale = Vector2(0.5,0.5)
			if once == true:
				area.position.y += 40
				once = false
			velocity.x =0
			velocity.y = 0
			animation.play("crouch")
			if not is_on_floor():
				switch_state(STATE.FALL)
			if Input.is_action_just_released("crouch"):
				switch_state(STATE.FLOOR)
		STATE.CHOKING:
			audio_stream_player_2d.stop()
			print(123)
			animation.play("choking")
			if direction and is_on_floor():
				switch_state(STATE.FLOOR)
			if globals.choke == true:
				switch_state(STATE.CHOKING)
			if Input.is_action_just_pressed("jump"):
				timer.stop()
				jump_velocity = -400
				switch_state(STATE.JUMP)
			if not is_on_floor():
				switch_state(STATE.FALL)
			if Input.is_action_just_pressed("crouch"):
				switch_state(STATE.CROUCH)
				
		STATE.KICK_FALL:
			audio_stream_player_2d.stop()
			if kicK_fall == false:
				animation.play("fall_from_kick")
				kicK_fall = true
			if animation.animation == "fall_from_kick" and animation.frame == 8 and direction and is_on_floor():
				switch_state(STATE.FLOOR)
			if animation.animation == "fall_from_kick" and animation.frame == 8 and not is_on_floor():
				switch_state(STATE.FALL)
		STATE.BURN:
			audio_stream_player_2d.stop()
			animation.play("burn")
			if direction and is_on_floor():
				switch_state(STATE.FLOOR)
			if globals.choke == true:
				switch_state(STATE.CHOKING)
			if Input.is_action_just_pressed("jump"):
				timer.stop()
				jump_velocity = -400
				switch_state(STATE.JUMP)
			if not is_on_floor():
				switch_state(STATE.FALL)
			if Input.is_action_just_pressed("crouch"):
				switch_state(STATE.CROUCH)
	if self:
		move_and_slide()
			
func switch_state(state_to):
	active_state = state_to
	
	match active_state:
		STATE.FLOOR:
			pass
		STATE.FALL:
			animation.play("fall")
		STATE.JUMP:
			animation.play("jump")
		STATE.CHOKING:
			animation.play("choking")
