extends Control

@onready var name_input: LineEdit = $VBoxContainer/NameInput
@onready var element_option: OptionButton = $VBoxContainer/ElementOption
@onready var confirm_button: Button = $VBoxContainer/ConfirmButton

const ELEMENTS := ["Metal", "Madeira", "Água", "Fogo", "Terra"]

func _ready() -> void:
	for el in ELEMENTS:
		element_option.add_item(el)
	confirm_button.pressed.connect(_on_confirm_pressed)

func _on_confirm_pressed() -> void:
	var chosen_name := name_input.text.strip_edges()
	if chosen_name.is_empty():
		chosen_name = "Discípulo Sem Nome"

	var chosen_element := element_option.get_item_text(element_option.selected)
	GameState.create_character(chosen_name, chosen_element)
	SaveManager.save_game()
	get_tree().change_scene_to_file("res://scenes/WorldMap.tscn")
