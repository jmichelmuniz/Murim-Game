extends Node

var player_name: String = ""
var player_element: String = "Neutro"

var realm: String = "Condensação de Qi - Nv. 1"
var combat_power: int = 10 # Será calculado depois conforme sua fórmula
var current_hp: int = 100
var max_hp: int = 100
var current_qi: int = 50
var max_qi: int = 100
var spirit_stones: int = 100

var has_created_character: bool = false
var selected_zone: String = ""

# --- Dados de Seita---
var sect_name: String = "Sem Seita"

# --- Corpo (Cultivação Externa) ---
var external_realm: String = "Tempera do Corpo - Nv. 1"
var external_xp: int = 0
var external_xp_max: int = 100
var training_xp: int = 0 # Adquirido em treino e combate -> convertido em Meditar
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
var elemental_xp: int = 0 # Adquirido por pílulas -> convertido em Meditar
var cultivation_method: String = "Técnica Básica de Respiração"

# --- Inventário (Anel Espacial) ---
# Ex: [{"name": "Pílula de Qi", "amount": 3}]
var inventory: Array = []

# --- Combate (Deck) ---
var player_deck: Array = []

# Métodos de cultivação: { "internal_rate": float, "external_rate": float }
const CULTIVATION_METHODS := {
	"Técnica Básica de Respiração": {"internal_rate": 1.0, "external_rate": 1.0},
	"Sutra do Núcleo Elemental": {"internal_rate": 1.25, "external_rate": 0.75},
	"Escritura do Corpo de Ferro": {"internal_rate": 0.75, "external_rate": 1.25},
}

func create_character(char_name: String, element: String) -> void:
	player_name = char_name.strip_edges()
	player_element = element
	has_created_character = true

#Funções de meditação
func get_current_rates() -> Dictionary:
	if CULTIVATION_METHODS.has(cultivation_method):
		return CULTIVATION_METHODS[cultivation_method]
	return {"internal_rate": 1.0, "external_rate": 1.0}

func meditate_all(internal_amount: int = -1, external_amount: int = -1) -> Dictionary:
	var rates: Dictionary = get_current_rates()
	var internal_rate: float = float(rates.get("internal_rate", 1.0))
	var external_rate: float = float(rates.get("external_rate", 1.0))

	var elem_to_spend: int = elemental_xp if internal_amount < 0 else mini(internal_amount, elemental_xp)
	var train_to_spend: int = training_xp if external_amount < 0 else mini(external_amount, training_xp)

	var gained_internal: int = 0
	var gained_external: int = 0

	if elem_to_spend > 0:
		elemental_xp -= elem_to_spend
		gained_internal = maxi(1, int(floor(float(elem_to_spend) * internal_rate)))
		internal_xp += gained_internal
		_check_internal_breakthrough()

	if train_to_spend > 0:
		training_xp -= train_to_spend
		gained_external = maxi(1, int(floor(float(train_to_spend) * external_rate)))
		external_xp += gained_external
		_check_external_breakthrough()

	return {
		"spent_elemental": elem_to_spend,
		"gained_internal": gained_internal,
		"spent_training": train_to_spend,
		"gained_external": gained_external,
	}

func _check_internal_breakthrough() -> void:
	while internal_xp >= internal_xp_max:
		internal_xp -= internal_xp_max
		internal_xp_max = int(internal_xp_max * 1.25)
		# Troque por uma tabela de reinos quando quiser
		internal_realm = internal_realm + " +"

func _check_external_breakthrough() -> void:
	while external_xp >= external_xp_max:
		external_xp -= external_xp_max
		external_xp_max = int(external_xp_max * 1.25)
		external_realm = external_realm + " +"

#Funções de inventario
#Formato: {"id": String, "name": String, "category": String, "sell_price": int, "amount": int}
func add_item(item_id: String, item_name: String, category: String, sell_price: int, amount: int = 1) -> void:
	if amount <= 0:
		return

	for entry in inventory:
		if str(entry.get("id", "")) == item_id:
			entry["amount"] = int(entry.get("amount", 0)) + amount
			return

	inventory.append({
		"id": item_id,
		"name": item_name,
		"category": category,
		"sell_price": sell_price,
		"amount": amount,
	})

func remove_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0:
		return false

	for i in range(inventory.size()):
		var entry: Dictionary = inventory[i]
		if str(entry.get("id", "")) == item_id:
			var current_amount: int = int(entry.get("amount", 0))
			if current_amount < amount:
				return false
			var remaining: int = current_amount - amount
			if remaining <= 0:
				inventory.remove_at(i)
			else:
				entry["amount"] = remaining
			return true

	return false

func get_item_amount(item_id: String) -> int:
	for entry in inventory:
		if str(entry.get("id", "")) == item_id:
			return int(entry.get("amount", 0))
	return 0

func buy_item(item: Dictionary) -> bool:
	var price: int = int(item.get("buy_price", 0))
	if price <= 0 or spirit_stones < price:
		return false

	spirit_stones -= price
	add_item(
		str(item.get("id", "")),
		str(item.get("name", "")),
		str(item.get("category", "Geral")),
		int(item.get("sell_price", 0)),
		1
	)
	return true

func sell_item(item_id: String) -> bool:
	for entry in inventory:
		if str(entry.get("id", "")) == item_id:
			var current_amount: int = int(entry.get("amount", 0))
			if current_amount <= 0:
				return false
			var sell_price: int = int(entry.get("sell_price", 0))
			if not remove_item(item_id, 1):
				return false
			spirit_stones += sell_price
			return true
	return false
