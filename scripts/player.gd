extends CharacterBody2D

var control_modifiers = {
	"normal": {
		"horizontal": 1,
		"jump": 1
	},
	"inverted_horiz": {
		"horizontal": -1,
		"jump": 1
	},
	"inverted_vert": {
		"horizontal": 1,
		"jump": -1
	},
	"fully_inverted": {
		"horizontal": -1,
		"jump": -1
	}
}

var current_modifier = "normal"

func get_control_multiplier(input_name: String) -> float:
	return control_modifiers[current_modifier][input_name]
	
func set_modifier():
#	if control_modifiers.has(new_modifier):
#		current_modifier = new_modifier
	if checkpt.level == 1:
		current_modifier = "inverted_horiz"

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _process(_delta: float) -> void:
	if position.y > 800:
		die()


func _physics_process(delta: float) -> void:
	set_modifier()
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * get_control_multiplier("jump")

	var direction := Input.get_axis("left", "right")
	direction *= get_control_multiplier("horizontal")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
func die() -> void:
	if checkpt.check_point_pos != Vector2.ZERO:
		global_position = checkpt.check_point_pos
	else:
		global_position = Vector2(63, 350)
	velocity = Vector2.ZERO
