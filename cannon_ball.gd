extends Area2D

@onready var player = get_node("/root/Game/Player")
var bullet_rotate = true
var once = false
var move = false
var once_2 = false
func _ready() -> void:
	body_entered.connect(player_collision)
func _process(delta: float) -> void:
	
	if not player:
		return
	var direction
	
	if direction == null and once == false:
		direction = global_position.direction_to(player.global_position)
		rotation_degrees = rad_to_deg(direction.angle())
		once = true
	if globals.move == true:
		once_2 = true
	if once_2 == true:
		global_position += transform.x * 800 * delta
	
func player_collision(body):
	if body.is_in_group("player"):
		globals.health -= 20
		queue_free()
	


	
