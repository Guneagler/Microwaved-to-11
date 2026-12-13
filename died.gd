extends Control
@onready var texture_button: TextureButton = $TextureButton
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _ready() -> void:
	texture_button.pressed.connect(func():
		get_tree().change_scene_to_file("res://levels.tscn")
		)
	texture_button.mouse_entered.connect(func():audio_stream_player_2d.play())
		
