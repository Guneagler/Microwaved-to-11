extends CanvasLayer

@onready var texture_progress_bar: TextureProgressBar = $TextureProgressBar

var health_player = 100: set = health, get = get_health
var once = true
func _ready():
	pass
func _process(delta: float) -> void:
	health_player = globals.health

func health(new_health):
	if new_health < health_player and once == true:
		var tween := create_tween()
		tween.tween_property(texture_progress_bar,"value",new_health,0.9)
		tween.finished.connect(func():
			once = true
			)
		once = false

func get_health():
	return texture_progress_bar.value
