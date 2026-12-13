extends Node2D
@onready var bomb_timer: Timer = $bomb_timer
const BOMB = preload("uid://dfyycir3ojccv")
@onready var player: CharacterBody2D = $Player
var once = false
var plane = false
var once_2 = false
func _ready() -> void:
	bomb_timer.timeout.connect(falling)
	globals.health = 100
func _process(delta: float) -> void:
	if player == null:
		return
	if player.global_position.x >= 1700 and once == false:
		var bomb = BOMB.instantiate()
		get_tree().root.add_child(bomb)
		bomb.global_position = Vector2(2400,-160)
		once = true
	if player.global_position.x >= 3800:
		plane = true
	if player.global_position.x >= 8900 and once_2 == false:
		bomb_timer.start()	
		once_2 = true
func falling():
		var bomb_ins =BOMB.instantiate()
		self.add_child(bomb_ins)
		bomb_ins.global_position = Vector2(randf_range(9000,12400),randf_range(0,100))
			
				
