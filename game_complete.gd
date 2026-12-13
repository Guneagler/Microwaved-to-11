extends Control


@onready var texture_button: TextureButton = $TextureButton

func _ready() -> void:
	texture_button.pressed.connect(func():
		get_tree().change_scene_to_file("res://menu.tscn")
		)

func _input(event: InputEvent) -> void:
	pass
