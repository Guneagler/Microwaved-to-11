extends Control

@onready var _1: TextureButton = $"1"
@onready var _2: TextureButton = $"2"
@onready var _3: TextureButton = $"3"
@onready var _4: TextureButton = $"4"
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2

func _ready():
	_1.pressed.connect(func():
		
		get_tree().change_scene_to_file("res://game.tscn")
		)

	_2.pressed.connect(func():

		get_tree().change_scene_to_file("res://level_@.tscn")
	)
	_3.pressed.connect(func():
		
		get_tree().change_scene_to_file("res://level_3.tscn")
	)
	_4.pressed.connect(func():
		
		get_tree().change_scene_to_file("res://boss_level.tscn")
	)


	_1.mouse_entered.connect(func():audio_stream_player_2d.play())
	_2.mouse_entered.connect(func():audio_stream_player_2d.play())
	_3.mouse_entered.connect(func():audio_stream_player_2d.play())
	_4.mouse_entered.connect(func():audio_stream_player_2d.play())
func _process(delta: float) -> void:
	pass
	
