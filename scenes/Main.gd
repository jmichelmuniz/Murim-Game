extends Node

func _ready() -> void:
	SaveManager.load_game()
	
	if GameState.has_created_character:
		get_tree().change_scene_to_file("res://scenes/WorldMap.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/CharacterCreation.tscn")
