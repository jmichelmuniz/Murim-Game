extends Control

func _ready() -> void:
	var info := $MarginContainer/VBoxContainer/InfoLabel
	info.text = """Nome: %s (%s)
Seita: %s
Poder de Luta: "A calcular (Sem atributos base ainda)"

--- Cultivação ---
Interna: %s
Externa: %s

--- Atributos Gerais ---
HP: %d / %d
Qi: %d / %d
Pedras Espirituais: %d""" % [
		GameState.player_name, GameState.player_element,
		GameState.sect_name,
		GameState.internal_realm,
		GameState.external_realm,
		GameState.current_hp, GameState.max_hp,
		GameState.current_qi, GameState.max_qi,
		GameState.spirit_stones
	]

	$MarginContainer/VBoxContainer/BackButton.pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)
