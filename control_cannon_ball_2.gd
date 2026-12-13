extends Area2D

@onready var player = get_node("/root/Game/Player")
var bullet_rotate = true
var once = false
var direction
func _ready() -> void:
	body_entered.connect(player_collision)
	area_entered.connect(player_collision)
func _process(delta: float) -> void:
	

	print(globals.boss_health)
	global_position += Vector2.from_angle(deg_to_rad(-direction)) * 800 * delta
	
func player_collision(body):
	if body.is_in_group("enemy"):
		body.queue_free()
		queue_free()
	
	if body.is_in_group("boss"):
		globals.boss_health -= 5
		queue_free()


	
