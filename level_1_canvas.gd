extends CanvasLayer
@onready var color_rect: ColorRect = $ColorRect
@onready var burn_timer: Timer = $"../burn_timer"
@onready var player: CharacterBody2D = $"../Player"

@onready var timer: Timer = $"../Timer"

func _ready() -> void:
	color_rect.modulate.a = 0
	timer.timeout.connect(func():
		modulate()
		burn_timer.start()
		)
	burn_timer.timeout.connect(func ():
		
		globals.health -= 5
		)

func modulate():
	print(4)
	player.burning = true
	var tween:= create_tween()
	tween.tween_property(color_rect,"modulate:a",0.4,2)
