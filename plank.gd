extends Area2D
var mouse = false

@onready var plank: AnimatedSprite2D = $Plank
var direction
var mouse_move = false
func _ready() -> void:
	mouse_entered.connect(mouse_that_entered)
	mouse_exited.connect(mouse_that_exited)

func _process(delta: float) -> void:
	if mouse_move == false:
		return
	
	direction = global_position.direction_to(get_global_mouse_position())
	rotation_degrees = rad_to_deg(direction.angle())
	rotation_degrees = clamp(rotation_degrees,0,90)
func mouse_that_entered():

	mouse = true
	if mouse:
		plank.play("outline")
		
func mouse_that_exited():
	mouse = false
	plank.play("default")
	
func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and mouse:
		mouse_move = not mouse_move
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and mouse == false:
		mouse_move = false

	
		
		
