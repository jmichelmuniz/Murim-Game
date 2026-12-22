extends Control

func _ready() -> void:
	var info := $MarginContainer/VBoxContainer/InfoLabel
	info.text = """Cultivação Interna: %s
XP Interno: %d / %d

Método de Cultivação Atual:
%s""" % [
		GameState.internal_realm,
		GameState.internal_xp,
		GameState.internal_xp_max,
		GameState.cultivation_method
	]

	$MarginContainer/VBoxContainer/BackButton.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)
