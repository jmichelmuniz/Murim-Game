extends Node

const SAVE_PATH := "user://savegame.json"

func save_game() -> void:
	var data := {
		"player_name": GameState.player_name,
		"player_element": GameState.player_element,
		"realm": GameState.realm,
		"current_hp": GameState.current_hp,
		"max_hp": GameState.max_hp,
		"current_qi": GameState.current_qi,
		"max_qi": GameState.max_qi,
		"spirit_stones": GameState.spirit_stones,
		"has_created_character": GameState.has_created_character,
		
		"combat_power": GameState.combat_power,
		"sect_name": GameState.sect_name,
		"blacksmithing_level": GameState.blacksmithing_level,
		"alchemy_level": GameState.alchemy_level,
		"talisman_level": GameState.talisman_level,
		"external_realm": GameState.external_realm,
		"external_xp": GameState.external_xp,
		"external_xp_max": GameState.external_xp_max,
		"weapon_mastery": GameState.weapon_mastery,
		"internal_realm": GameState.internal_realm,
		"internal_xp": GameState.internal_xp,
		"internal_xp_max": GameState.internal_xp_max,
		"cultivation_method": GameState.cultivation_method,
		"inventory": GameState.inventory,
		"player_deck": GameState.player_deck
	}

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Erro ao abrir arquivo para salvar: %s" % FileAccess.get_open_error())
		return

	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	print("Jogo salvo em: ", ProjectSettings.globalize_path(SAVE_PATH))

func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		push_error("Erro ao abrir arquivo para carregar: %s" % FileAccess.get_open_error())
		return false

	var content := file.get_as_text()
	file.close()

	var parsed = JSON.parse_string(content)
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("Save corrompido ou em formato inválido.")
		return false

	# O segundo parâmetro do .get() é o valor padrão caso um campo novo não exista no save antigo
	GameState.player_name = parsed.get("player_name", "")
	GameState.player_element = parsed.get("player_element", "Neutro")
	GameState.realm = parsed.get("realm", "Condensação de Qi - Nv. 1")
	GameState.current_hp = int(parsed.get("current_hp", 100))
	GameState.max_hp = int(parsed.get("max_hp", 100))
	GameState.current_qi = int(parsed.get("current_qi", 50))
	GameState.max_qi = int(parsed.get("max_qi", 100))
	GameState.spirit_stones = int(parsed.get("spirit_stones", 0))
	GameState.has_created_character = bool(parsed.get("has_created_character", false))
	
	GameState.combat_power = int(parsed.get("combat_power", 10))
	GameState.sect_name = (parsed.get("sect_name", "Sem Seita"))
	GameState.blacksmithing_level = int(parsed.get("blacksmithing_level", 1))
	GameState.alchemy_level = int(parsed.get("alchemy_level", 1))
	GameState.talisman_level = int(parsed.get("talisman_level", 1))
	GameState.external_realm = (parsed.get("external_realm", "Tempera do Corpo - Nv. 1"))
	GameState.external_xp = int(parsed.get("external_xp", 0))
	GameState.external_xp_max = int(parsed.get("external_xp_max", 100))
	GameState.weapon_mastery = (parsed.get("weapon_mastery", {}))
	GameState.internal_realm = (parsed.get("internal_realm", "Condensação de Qi - Nv. 1"))
	GameState.internal_xp = int(parsed.get("internal_xp", 0))
	GameState.internal_xp_max = int(parsed.get("internal_xp_max", 100))
	GameState.cultivation_method = (parsed.get("cultivation_method", "Técnica Básica de Respiração"))
	GameState.inventory = (parsed.get("inventory", []))
	GameState.player_deck = (parsed.get("player_deck", []))

	return true

func delete_save() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)
	GameState.has_created_character = false
	GameState.player_name = ""
	GameState.player_element = "Neutro"
	GameState.realm = "Condensação de Qi - Nv. 1"
	GameState.current_hp = 100
	GameState.max_hp = 100
	GameState.current_qi = 50
	GameState.max_qi = 100
	GameState.spirit_stones = 0
	
	GameState.combat_power = 10
	GameState.sect_name = "Sem Seita"
	GameState.blacksmithing_level = 1
	GameState.alchemy_level = 1
	GameState.talisman_level = 1
	GameState.external_realm = "Tempera do Corpo - Nv. 1"
	GameState.external_xp = 0
	GameState.external_xp_max = 100
	GameState.weapon_mastery = {}
	GameState.internal_realm = "Condensação de Qi - Nv. 1"
	GameState.internal_xp = 0
	GameState.internal_xp_max = 100
	GameState.cultivation_method = "Técnica Básica de Respiração"
	GameState.inventory = []
	GameState.player_deck = []
