extends Control

func _ready() -> void:
	var vbox: VBoxContainer = $MarginContainer/VBoxContainer

	vbox.get_node("BtnShop").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/village/ShopPanel.tscn")
	)
	vbox.get_node("BtnBoard").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/village/QuestBoard.tscn")
	)
	vbox.get_node("BtnBlacksmith").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/village/BlacksmithPanel.tscn")
	)
	vbox.get_node("BackButton").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/WorldMap.tscn")
	)
