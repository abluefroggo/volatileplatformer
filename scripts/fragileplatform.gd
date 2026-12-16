extends StaticBody2D

var triggered := false

@onready var timer = $Timer
@onready var collision = $CollisionShape2D

func _ready() -> void:
	add_to_group("fragile_platforms")
	$Area2D.body_entered.connect(_on_body_entered)
	timer.timeout.connect(_on_timer_timeout)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not triggered:
		triggered = true
		timer.start()
		
func _on_timer_timeout() -> void:
	hide()
	collision.set_deferred("disabled", true)

func reset_platform() -> void:
	show()
	collision.set_deferred("disabled", false)
	triggered = false
	timer.stop()
