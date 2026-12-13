extends Node2D
@onready var start: TextureButton = $VBoxContainer/start
@onready var how_to_play: TextureButton = $VBoxContainer/how_to_play
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var logo: Sprite2D = $Logo
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2


func _ready() -> void:
	animated_sprite_2d.modulate.a = 220
	how_to_play.pressed.connect(func():
		get_tree().change_scene_to_file("res://how_to_play.tscn")
		)
	start.pressed.connect(func():
		start.hide()
		how_to_play.hide()
		logo.hide()
		animated_sprite_2d.play("play")
	
		animated_sprite_2d.animation_finished.connect(func ():
			get_tree().change_scene_to_file("res://levels.tscn")
			)
		)
func _process(delta: float) -> void:
	if animated_sprite_2d.is_playing() and animated_sprite_2d.frame == 5 and not audio_stream_player_2d.playing:
		audio_stream_player_2d.play()
	elif animated_sprite_2d.is_playing() and animated_sprite_2d.frame == 6 and not audio_stream_player_2d_2.playing:
		audio_stream_player_2d_2.play()

		
