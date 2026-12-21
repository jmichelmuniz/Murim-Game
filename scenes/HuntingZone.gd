extends Control

@onready var local_name : Label = $VBoxContainer/Label

func _ready() -> void:
	local_name.text = GameState.selected_zone
	
	$VBoxContainer/BackButton.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/WorldMap.tscn")
	)
