extends Area2D
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer

var fall = false
func _ready():
	body_entered.connect(player_entered)
	body_exited.connect(player_exited)

func _process(delta: float) -> void:
	if fall == true:
		global_position.y += 1000 * delta
func player_entered(body):
	if body.is_in_group("player"):
		body.walking_speed = 31

func player_exited(body):
	if body.is_in_group("player"):
		body.walking_speed = 550
		
			
