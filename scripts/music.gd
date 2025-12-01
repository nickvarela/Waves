extends Node2D

@onready var intro_player = $IntroPlayer
@onready var main_player = $MainThemePlayer

func _ready():
	# Assign streams
	intro_player.stream = preload("res://assets/intro.wav")
	main_player.stream = preload("res://assets/main.wav")
	
	# Play first song
	intro_player.play()
	
	# Connect finished signal
	intro_player.finished.connect(_on_song1_finished)

func _on_song1_finished():
	# Start looping second song
	main_player.play()
