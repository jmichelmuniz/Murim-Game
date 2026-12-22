extends Control

func _ready() -> void:
	var vbox := $MarginContainer/VBoxContainer

	vbox.get_node("BtnStats").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/StatsPanel.tscn")
	)
	vbox.get_node("BtnCombat").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/CombatDeck.tscn")
	)
	vbox.get_node("BtnRing").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/SpatialRing.tscn")
	)
	vbox.get_node("BtnBody").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/BodyPanel.tscn")
	)
	vbox.get_node("BtnSoul").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/SoulPanel.tscn")
	)
	vbox.get_node("BtnMeditate").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/player/MeditatePanel.tscn")
	)
	vbox.get_node("BackButton").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/WorldMap.tscn")
	)
