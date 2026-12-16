extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var time = checkpt.completion_time
	var minutes = int(time) / 60
	var seconds = int(time) % 60
	var milliseconds = int((time - int(time)) * 1000)
	
	$TimeLabel.text = "TIME: %02d:%02d.%03d" % [minutes, seconds, milliseconds]
