extends Node2D

@onready var bomb_timer: Timer = $bomb_timer
@onready var player: CharacterBody2D = $Player
const BOMB = preload("uid://dfyycir3ojccv")
var once = true
var once_2 = true
const PLANE = preload("uid://ya7pg4lyiawi")
var plane = false
@onready var plane_timer: Timer = $plane_timer
func _ready() -> void:
	globals.health = 100
func _process(delta: float) -> void:
	if player.global_position.x >= 4250 and once == true:
		fall()
		once = false
	if player.global_position.x >= 6000 and once_2 == true:
		
		plane = true
		once_2 = false
func fall():
	for i in range(2):
		if bomb_timer.time_left <= 0.1:
			bomb_timer.start()
			bomb_timer.timeout.connect(func():
				var bomb_ins =BOMB.instantiate()
				self.add_child(bomb_ins)
				bomb_ins.global_position = Vector2(randf_range(4250,6000),randf_range(-500,0))
			
				)
