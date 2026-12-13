extends Area2D

@onready var player = get_node("/root/Game/Player")
@onready var gun = get_node("/root/Game/enemy1/gun")
@onready var timer: Timer = $Timer

var bullet_rotate = true
var once = false
var global_pos =self.global_position
func _ready() -> void:
	area_entered.connect(player_collision)
	timer.timeout.connect(func():
		queue_free()
		)
func _process(delta: float) -> void:
	
	if not player:
		return
	var direction
	
	if direction == null and once == false:
		direction = global_position.direction_to(player.global_position)
		rotation_degrees = rad_to_deg(direction.angle())
		timer.start()
		once = true
	
	global_position += transform.x * 450 * delta
	
func player_collision(body):
	if body.is_in_group("player"):
		globals.health -= 10
		queue_free()


	
