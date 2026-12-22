extends Control

func _ready() -> void:
	var mastery_text := ""
	for weapon in GameState.weapon_mastery:
		mastery_text += "%s: Nv. %d\n" % [weapon, GameState.weapon_mastery[weapon]]

	var info := $MarginContainer/VBoxContainer/InfoLabel
	info.text = """Cultivação Externa: %s
XP Externo: %d / %d

--- Maestria com Armas ---
%s""" % [
		GameState.external_realm,
		GameState.external_xp,
		GameState.external_xp_max,
		mastery_text
	]

	$MarginContainer/VBoxContainer/BackButton.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)
