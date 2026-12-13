extends Area2D


@onready var player = get_node("/root/Game/Player")
@onready var animation: AnimatedSprite2D = $flip/AnimatedSprite2D

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var player_area: Area2D = $flip/AnimatedSprite2D/player_area


@onready var cannon_pos: Marker2D = $flip/Node2D/CannonMoveable/cannon_pos



@onready var node_2d: Node2D = %Node2D




@onready var cannon_moveable: Sprite2D = %CannonMoveable



const CONTROL_CANNON_BALL = preload("uid://cucb18xqoulhq")
var mouse = false
var once = false
var direction
var once_2 = false
var mouse_move = false
func _ready():
	node_2d.hide()
	mouse_entered.connect(mouse_that_entered)
	mouse_exited.connect(mouse_that_exited)


func _physics_process(delta: float) -> void:
	if mouse_move != false:
	
		
		direction = global_position.direction_to(get_global_mouse_position())
		var direction_angle = direction.angle()

		cannon_moveable.rotation_degrees = rad_to_deg(-direction_angle)
		cannon_moveable.rotation_degrees = clamp(cannon_moveable.rotation_degrees,-34,32)
	
	if animation.animation == "fire" and animation.frame == 9 and once == true:
		audio_stream_player_2d.play()
		var cannon_ball = CONTROL_CANNON_BALL.instantiate()
		get_tree().root.add_child(cannon_ball)
		
		cannon_ball.direction = cannon_moveable.rotation_degrees
		cannon_ball.global_position = cannon_pos.global_position
		once = false
		animation.animation_finished.connect(func():
			if once_2 == false:
				animation.play("idle")
				once_2 = true
			)

func mouse_that_entered():

	mouse = true
	if mouse:
		animation.play("outline")
		
func mouse_that_exited():
	mouse = false
	animation.play("idle")
	
func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and mouse:
		node_2d.show()
		animation.hide()
		mouse_move = not mouse_move
		once = true
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and mouse == false and mouse_move == true:
		mouse_move = false
		animation.show()
		node_2d.hide()
		animation.play("fire")
		once_2 = false
