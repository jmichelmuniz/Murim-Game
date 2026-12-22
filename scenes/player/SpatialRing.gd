extends Control

@onready var vbox: VBoxContainer = $MarginContainer/VBoxContainer
@onready var info_label: Label = vbox.get_node("InfoLabel")
@onready var feedback_label: Label = vbox.get_node("FeedbackLabel")
@onready var item_list: VBoxContainer = vbox.get_node("ScrollContainer/ItemList")

# Efeitos de uso por item_id (pode expandir depois para equipamentos/cartas)
const ITEM_EFFECTS := {
	"qi_pill_low": {"elemental_xp": 25, "label": "+25 XP Elemental"},
}

func _ready() -> void:
	feedback_label.text = ""
	_refresh_inventory()

	vbox.get_node("BackButton").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)

func _refresh_inventory() -> void:
	info_label.text = "Pedras Espirituais: %d | XP Elemental: %d" % [
		GameState.spirit_stones,
		GameState.elemental_xp,
	]
	_clear_children(item_list)

	if GameState.inventory.is_empty():
		var empty_label := Label.new()
		empty_label.text = "Seu Anel Espacial está vazio."
		item_list.add_child(empty_label)
		return

	for entry in GameState.inventory:
		var item_id: String = str(entry.get("id", ""))
		var item_name: String = str(entry.get("name", "Item"))
		var category: String = str(entry.get("category", "Geral"))
		var amount: int = int(entry.get("amount", 0))

		var row := HBoxContainer.new()
		var label := Label.new()
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		label.text = "%s [%s] x%d" % [item_name, category, amount]
		row.add_child(label)

		if ITEM_EFFECTS.has(item_id):
			var use_btn := Button.new()
			use_btn.text = "Usar 1"
			use_btn.pressed.connect(func(): _on_use_item(item_id, item_name))
			row.add_child(use_btn)

		item_list.add_child(row)

func _on_use_item(item_id: String, item_name: String) -> void:
	if not ITEM_EFFECTS.has(item_id):
		return

	if not GameState.remove_item(item_id, 1):
		feedback_label.text = "Item indisponível."
		_refresh_inventory()
		return

	var effect: Dictionary = ITEM_EFFECTS[item_id]
	var gained_elem: int = int(effect.get("elemental_xp", 0))
	GameState.elemental_xp += gained_elem

	SaveManager.save_game()
	feedback_label.text = "Usou 1x %s (%s)" % [item_name, str(effect.get("label", ""))]
	_refresh_inventory()

func _clear_children(container: Node) -> void:
	for child in container.get_children():
		child.queue_free()
