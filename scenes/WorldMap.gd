extends Control

@onready var header_label: Label = $MarginContainer/VBoxContainer/HeaderLabel

func _ready() -> void:
	header_label.text = "%s | Elemento: %s\n%s" % [
		GameState.player_name,
		GameState.player_element,
		GameState.realm
	]

	$MarginContainer/VBoxContainer/BtnPlayer.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)
	$MarginContainer/VBoxContainer/BtnVillage.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/Village.tscn")
	)
	$MarginContainer/VBoxContainer/BtnSect.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/Sect.tscn")
	)

	$MarginContainer/VBoxContainer/BtnPlains.pressed.connect(
		func(): _enter_hunting_zone("Planícies")
	)
	$MarginContainer/VBoxContainer/BtnSwamp.pressed.connect(
		func(): _enter_hunting_zone("Pântano")
	)
	$MarginContainer/VBoxContainer/BtnMountains.pressed.connect(
		func(): _enter_hunting_zone("Montanhas")
	)

func _enter_hunting_zone(zone_name: String) -> void:
	GameState.selected_zone = zone_name
	get_tree().change_scene_to_file("res://scenes/HuntingZone.tscn")
