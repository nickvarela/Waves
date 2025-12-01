extends Control

var elapsed_time: int = 0
@onready var timer: Timer = $Timer
@onready var time_label: Label = $TimeLabel

func _ready():
	timer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout():
	elapsed_time += 1
	time_label.text = str(elapsed_time)
