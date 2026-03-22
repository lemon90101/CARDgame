extends Sprite2D


var can_press := true
var cooldown := 1

func _on_button_pressed() -> void:
	if not can_press:
		return

	can_press = false
	Globals.MONEY += 10
	print("plus 10")
	print("you have :", Globals.MONEY)

	await get_tree().create_timer(cooldown).timeout
	can_press = true
	if Globals.MONEY >= 100 or Globals.MONEY == 100 :
		get_tree().change_scene_to_file("res://MAIN.tscn")



@export var min_x: float = 0.0
@export var max_x: float = 800.0
@export var min_y: float = 0.0
@export var max_y: float = 600.0

@export var teleport_interval: float = 1

var _timer: float = 0.0

func _ready() -> void:
	randomize()

func _process(delta: float) -> void:
	_timer += delta
	if _timer >= teleport_interval:
		teleport_random()
		_timer = 0.0

func teleport_random() -> void:
	var new_x = randf_range(min_x, max_x)
	var new_y = randf_range(min_y, max_y)
	position = Vector2(new_x, new_y)
