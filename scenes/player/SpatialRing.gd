extends Control

func _ready() -> void:
	$MarginContainer/VBoxContainer/BackButton.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)
