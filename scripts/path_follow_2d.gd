extends PathFollow2D

@onready var anim_sprite = $AnimatedSprite2D

var speed: float = 200.0
var input: float = 0.0

var direction := 1  # -1 = up, 1 = down

func _input(event):
	if event.is_action_pressed("ui_accept"):
		direction = -1
	elif event.is_action_released("ui_accept"):
		direction = 1

func _process(delta):
	# Clamp between start and end of the parent Path2D's curve
	var path_curve = get_parent().curve

	var ratio_speed = speed / path_curve.get_baked_length()
	progress_ratio = clamp(progress_ratio + ratio_speed * -direction * delta, 0.0, 1.0)
	
