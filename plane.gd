extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var player = get_node("/root/Game/Player")
@onready var game = get_node("/root/Game")
func _ready() -> void:
	area_entered.connect(player_collision)
func _process(delta: float) -> void:
	if game:
		if game.plane == true:
			global_position += Vector2(-1,0) * 500 * delta
			audio_stream_player_2d.play()
func player_collision(body):
	if body.is_in_group("player"):
		globals.health -= 10
		queue_free()
