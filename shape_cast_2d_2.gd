extends ShapeCast2D
@onready var enemy_1: CharacterBody2D = $".."

func _physics_process(delta: float) -> void:
	if is_colliding():
		for i in range(5):
			
			var collider = self.get_collider(i)
			if collider != null:
				if collider.is_in_group("player"):
					enemy_1.colliding_right = true
	
