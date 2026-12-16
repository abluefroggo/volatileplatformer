class_name CheckPoint
extends Area2D

var activated := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not activated:
		activated = true
		checkpt.check_point_pos = global_position
		checkpt.level += 1
		print(checkpt.level)
		
		var animation = $checkpointtext/AnimationPlayer
		animation.play("checkpoint_notification")
