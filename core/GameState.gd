extends Node

var player_name: String = ""
var player_element: String = "Neutro"

var realm: String = "Condensação de Qi - Nv. 1"
var combat_power: int = 10 # Será calculado depois conforme sua fórmula
var current_hp: int = 100
var max_hp: int = 100
var current_qi: int = 50
var max_qi: int = 100
var spirit_stones: int = 0

var has_created_character: bool = false
var selected_zone: String = ""

# --- Dados de Seita e Proficiências ---
var sect_name: String = "Sem Seita"

var blacksmithing_level: int = 1 # Ferraria
var alchemy_level: int = 1       # Alquimia
var talisman_level: int = 1      # Talismãs

# --- Corpo (Cultivação Externa) ---
var external_realm: String = "Tempera do Corpo - Nv. 1"
var external_xp: int = 0
var external_xp_max: int = 100
var weapon_mastery := {
	"Espada": 1,
	"Sabre": 1,
	"Lança": 1,
	"Punhos": 1
}

# --- Alma (Cultivação Interna) ---
var internal_realm: String = "Condensação de Qi - Nv. 1"
var internal_xp: int = 0
var internal_xp_max: int = 100
var cultivation_method: String = "Técnica Básica de Respiração"

# --- Inventário (Anel Espacial) ---
# Ex: [{"name": "Pílula de Qi", "amount": 3}]
var inventory: Array = []

# --- Combate (Deck) ---
var player_deck: Array = []

func create_character(char_name: String, element: String) -> void:
	player_name = char_name.strip_edges()
	player_element = element
	has_created_character = true

	match element:
		"Terra":
			max_hp = 120
			current_hp = 120
		"Fogo":
			max_qi = 120
			current_qi = 120
