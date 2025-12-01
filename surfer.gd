extends CharacterBody2D

@onready var anim_sprite = $AnimatedSprite2D
@onready var timer: Timer = $Timer        # Add a Timer node as a child of Player
@onready var time_label: Label = $TimeLabel  # Optional: Label to show score

var speed: float = 200.0
var direction: int = 1  # -1 = up, 1 = down
var elapsed_time: int = 0

func _ready() -> void:
	# Connect the timer to increment elapsed_time
	timer.timeout.connect(_on_timer_timeout)
	timer.start()

func _input(event):
	if event.is_action_pressed("ui_accept"):
		direction = -1
	elif event.is_action_released("ui_accept"):
		direction = 1

func _process(_delta):
	if direction != 1:
		anim_sprite.play("left")
	elif direction != -1:
		anim_sprite.play("right")

# --- Timer callback ---
func _on_timer_timeout() -> void:
	elapsed_time += 1
	if time_label:
		time_label.text = str(elapsed_time)


func _on_area_2d_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
