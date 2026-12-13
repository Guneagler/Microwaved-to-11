extends  CharacterBody2D
@onready var player = null
@onready var gun: Node2D = $gun
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var enemy_gun: Sprite2D = $gun/EnemyGun
@onready var gun_pos: Marker2D = $gun_pos
@onready var bullet_pos: Marker2D = $gun/bullet_pos
@onready var timer: Timer = $Timer
const BULLET = preload("uid://dubksu3kb6rd1")
@onready var enemy_1: Area2D = $enemy1
var colliding_right = false
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	timer.timeout.connect(fire)
	player = get_tree().get_first_node_in_group("player")
func _physics_process(delta: float) -> void:

	if not player:
		return
	gun.global_position = gun_pos.global_position
	var player_position_x = global_position.x - player.global_position.x
	if player_position_x > 0:
		enemy_gun.flip_v = true

		animation.flip_h = false
	else:
		enemy_gun.flip_v = false
		animation.flip_h = true
	if player_position_x > 700 and player_position_x < 1100:
		if timer.is_stopped():
			timer.start()
		animation.flip_h = true
		animation.play("running")
		global_position.x = move_toward(self.global_position.x, player.global_position.x, 180 * delta)
	elif player_position_x < -700 and player_position_x >-1100:
		if timer.is_stopped():
			timer.start()
		animation.flip_h = false
		global_position.x = move_toward(self.global_position.x, player.global_position.x, 180 * delta)
		animation.play("running")
		global_position.x = move_toward(self.global_position.x, player.global_position.x, 180 * delta)
	elif player_position_x <= 1101 or player_position_x <= -1101:
		animation.play('idle')
		if timer.is_stopped():
			timer.start()
	else:

		animation.play("idle")
	gun.look_at(player.global_position)
	move_and_slide()
	if not is_on_floor():
		global_position.y += 1000 * delta
func fire():
	
	timer.stop()
	audio_stream_player_2d.play()
	var bullet_ins = BULLET.instantiate()
	get_tree().root.add_child(bullet_ins)
	bullet_ins.global_position = bullet_pos.global_position
	bullet_ins.rotation = 0
	
	bullet_ins.bullet_rotate = false
