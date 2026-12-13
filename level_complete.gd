extends Control
@onready var texture_button: TextureButton = $TextureButton
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2


func _ready() -> void:
	texture_button.pressed.connect(func():
		audio_stream_player_2d_2.play()
		get_tree().change_scene_to_file("res://levels.tscn")
		)
	texture_button.mouse_entered.connect(func(): audio_stream_player_2d.play())
