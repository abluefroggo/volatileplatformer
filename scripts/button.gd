extends Control

@export var gamepath: String = "res://scenes/main.tscn"

@onready var play: Button = $MarginContainer/ButtonContainer/Button
@onready var tutorial: Button = $MarginContainer/ButtonContainer/Button2
@onready var settings: Button = $MarginContainer/ButtonContainer/Button3
@onready var credits: Button = $MarginContainer/ButtonContainer/Button4
@onready var quit: Button = $MarginContainer/ButtonContainer/Button5

@onready var credits_popup: Control = $CreditsPopup

func _ready() -> void:
	play.pressed.connect(_on_play_pressed)
	credits.pressed.connect(_on_credits_pressed)
	quit.pressed.connect(_on_quit_pressed)
	
	credits_popup.visible = false

func _on_play_pressed() -> void:
	if ResourceLoader.exists(gamepath):
		get_tree().change_scene_to_file(gamepath)
	else:
		push_warning("game scene not found")
		
func _on_credits_pressed() -> void:
	credits_popup.visible = not credits_popup.visible
func _on_quit_pressed() -> void:
	get_tree().quit()
