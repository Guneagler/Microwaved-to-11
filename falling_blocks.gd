extends Area2D
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
var fall = false
func _ready():
	body_entered.connect(player_entered)

func _process(delta: float) -> void:
	if fall == true:
		global_position.y += 1000 * delta
func player_entered(body):
	if body.is_in_group("player"):
		animation.play("breaking")
		animation.animation_finished.connect(func():
			fall = true
			)
			
