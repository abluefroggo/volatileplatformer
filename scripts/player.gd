extends CharacterBody2D

@onready var timer_label = get_tree().current_scene.get_node("CanvasLayer/TimerLabel")

var elapsed_time := 0.0
var timer_running := true

var deaths := 0
var last_on_floor = Time.get_ticks_msec()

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

var current_modifier := "normal"

func get_control_multiplier(input_name: String) -> float:
	return control_modifiers[current_modifier][input_name]
	
func set_modifier(new_modifier: String = "") -> void:
	if new_modifier != "" and control_modifiers.has(new_modifier):
		current_modifier = new_modifier
		return
	if checkpt.level == 1:
		current_modifier = "inverted_horiz"
	if checkpt.level == 2:
		jump_chain_limit = 4
		current_modifier = "normal"
	if checkpt.level == 3:
		jump_chain_limit = 2
	if checkpt.level == 4:
		timer_running = false
		checkpt.completion_time = elapsed_time
		checkpt.level = 0
		die()
		get_tree().change_scene_to_file("res://scenes/end.tscn")
		

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const COYOTE_TIME_MSEC = 500
const HOLD := 0.2

var last_on_floor_msec: int = 0
var can_coyote: bool = true

var jump_chain_limit := 2
var jumps := 0

var holdtime := 0.0

func _process(delta: float) -> void:
	if timer_running:
		elapsed_time += delta
	var minutes = int(elapsed_time) / 60
	var seconds = int(elapsed_time) % 60
	var milliseconds = int((elapsed_time - int(elapsed_time)) * 1000)
	
	timer_label.text = "%02d:%02d.%03d" % [minutes, seconds, milliseconds]
	if position.y > 800:
		deaths += 1
		die()

func _physics_process(delta: float) -> void:
	set_modifier()
	if not is_on_floor():
		velocity += get_gravity() * delta
	var now := Time.get_ticks_msec()
	var within_coyote := (now - last_on_floor_msec) < COYOTE_TIME_MSEC and can_coyote
	if Input.is_action_just_pressed("jump"):
		#print("f:", is_on_floor(), " cc: ", can_coyote, " e:", now - last_on_floor_msec)
		#print(jumps)
		if (is_on_floor() or within_coyote or jumps < jump_chain_limit):
			holdtime = 0.0
			velocity.y = JUMP_VELOCITY * get_control_multiplier("jump")
			can_coyote = false
			jumps += 1
	if Input.is_action_pressed("jump"):
		holdtime += delta
	if Input.is_action_just_released("jump") and velocity.y < 0:
		#if holdtime < HOLD:
			#velocity.y *= 0.5
		if holdtime > HOLD:
			velocity.y *= 1.2
	var direction := Input.get_axis("left", "right")
	direction *= get_control_multiplier("horizontal")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if is_on_floor():
		jumps = 0
		last_on_floor_msec = Time.get_ticks_msec()
		can_coyote = true
func die() -> void:
	if checkpt.check_point_pos != Vector2.ZERO:
		global_position = checkpt.check_point_pos
	else:
		global_position = Vector2(63, 350)
	velocity = Vector2.ZERO
	
	for platform in get_tree().get_nodes_in_group("fragile_platforms"):
		platform.reset_platform()
