extends Control

@onready var bar = $Bar
@onready var board = $Bar/BoardIcon  # now a child of Bar

var move_speed := 200.0
var direction := 1  # -1 = up, 1 = down

func _ready():
	var bar_height = bar.size.y
	var sprite_half_height = board.get_rect().size.y / 2.0
	board.position.y = bar_height - sprite_half_height
	
func _input(event):
	if event.is_action_pressed("ui_accept"):
		direction = -1
	elif event.is_action_released("ui_accept"):
		direction = 1

func _process(delta):
	if direction != 0:
		var new_y = board.position.y + direction * move_speed * delta
		var bar_height = bar.size.y
		var sprite_half_height = board.get_rect().size.y / 2.0

		# Clamp the center position so the sprite stays fully inside the bar
		new_y = clamp(new_y, sprite_half_height, bar_height - sprite_half_height)
		board.position.y = new_y
