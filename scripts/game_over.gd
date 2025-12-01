extends Node2D

@onready var score_label: Label = $ScoreLabel   # Make sure you have a Label named "ScoreLabel"

func _ready() -> void:
	# Unpause so input works
	get_tree().paused = false

func set_score(score: int) -> void:
	# Update the label with the score
	score_label.text = "Score: %d" % score

func _process(_delta: float) -> void:
	# Restart game when pressing Space (ui_accept)
	if Input.is_action_just_pressed("ui_accept"):
		restart_game()

func restart_game() -> void:
	# Reload the main game scene
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	
