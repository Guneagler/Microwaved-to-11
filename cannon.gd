extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var player = get_node("/root/Game/Player")
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_area: Area2D = $player_area
@onready var cannon_pos: Marker2D = $cannon_pos
const CANNON_BALL = preload("uid://cnkn2p01bymkr")
var once_2 = true
var once = false
var cannon_ball
func _ready():
	player_area.body_entered.connect(player_entered)
	player_area.body_exited.connect(player_exited)
	
func _process(delta: float) -> void:
	
	if not player:
		return
	if once_2 == true and animation.frame == 8 and once== true:
		audio_stream_player_2d.play()
		globals.move = false
		cannon_ball = CANNON_BALL.instantiate()
		get_tree().root.add_child(cannon_ball)
		cannon_ball.hide()
		cannon_ball.global_position = cannon_pos.global_position
		once_2 = false
		
		
	if once == true and animation.frame == 9:
		if cannon_ball != null:
			cannon_ball.show()
			globals.move = true
			once = false


func player_entered(body):

	if body.is_in_group("player"):
		animation.play("fire")
		once = true
		once_2 = true
		animation.animation_finished.connect(func():

				animation.play("idle")
				
				)
func player_exited(body):
	once_2 = false
	if body.is_in_group("player"):
		if animation.animation == "fire":
			animation.play("idle")

			
		else:
			animation.play("idle")
