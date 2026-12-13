extends Area2D

func _ready() -> void:
	area_entered.connect(func(area):
		if area.is_in_group("player"):
			get_tree().change_scene_to_file("res://level_complete.tscn")
		)
		
