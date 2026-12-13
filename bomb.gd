extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var player = get_node("/root/Game/Player")
var bullet_rotate = true
var once = false
var speed := 500
func _ready() -> void:
	area_entered.connect(player_collision)
	animated_sprite_2d.play("explosion")
	animated_sprite_2d.animation_finished.connect(func():
		dissapear()
		)
func _process(delta: float) -> void:
	
	if not player:
		return
	global_position.y += speed * delta
	if animated_sprite_2d.frame == 8:
		audio_stream_player_2d.play()
		collision_shape_2d.scale = Vector2(8,8)
	elif animated_sprite_2d.frame == 10:
		collision_shape_2d.scale = Vector2(0,0)
func player_collision(body):
	if body.is_in_group("player"):
		if collision_shape_2d.scale == Vector2(8,8) or  collision_shape_2d.scale == Vector2(0,0):
			globals.health -= 10
			speed = 0
		else:
			speed = 0
			globals.health -= 10
func dissapear():
	queue_free()

	
