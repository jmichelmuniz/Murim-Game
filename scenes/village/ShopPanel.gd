extends Control

@onready var vbox: VBoxContainer = $MarginContainer/VBoxContainer
@onready var money_label: Label = vbox.get_node("MoneyLabel")
@onready var feedback_label: Label = vbox.get_node("FeedbackLabel")
@onready var buy_list: VBoxContainer = vbox.get_node("ScrollContainer/BuyList")
@onready var sell_list: VBoxContainer = vbox.get_node("ScrollContainer2/SellList")

const SHOP_CATALOG := [
	{
		"id": "qi_pill_low",
		"name": "Pílula de Qi Menor",
		"category": "Pílula",
		"buy_price": 25,
		"sell_price": 12,
	},
	{
		"id": "iron_ore",
		"name": "Minério de Ferro Espiritual",
		"category": "Material",
		"buy_price": 15,
		"sell_price": 7,
	},
	{
		"id": "talisman_paper",
		"name": "Papel de Talismã",
		"category": "Material",
		"buy_price": 20,
		"sell_price": 10,
	},
]

func _ready() -> void:
	feedback_label.text = ""
	_refresh_shop()

	vbox.get_node("BackButton").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/Village.tscn")
	)

func _refresh_shop() -> void:
	money_label.text = "Pedras Espirituais: %d" % GameState.spirit_stones
	_rebuild_buy_list()
	_rebuild_sell_list()

func _clear_children(container: Node) -> void:
	for child in container.get_children():
		child.queue_free()

func _rebuild_buy_list() -> void:
	_clear_children(buy_list)

	for item in SHOP_CATALOG:
		var row := HBoxContainer.new()
		var label := Label.new()
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		label.text = "%s (%d Pedras)" % [str(item["name"]), int(item["buy_price"])]

		var btn := Button.new()
		btn.text = "Comprar"
		btn.disabled = GameState.spirit_stones < int(item["buy_price"])
		btn.pressed.connect(func(): _on_buy_pressed(item))

		row.add_child(label)
		row.add_child(btn)
		buy_list.add_child(row)

func _rebuild_sell_list() -> void:
	_clear_children(sell_list)

	if GameState.inventory.is_empty():
		var empty_label := Label.new()
		empty_label.text = "Nenhum item no Anel Espacial para vender."
		sell_list.add_child(empty_label)
		return

	for entry in GameState.inventory:
		var item_id: String = str(entry.get("id", ""))
		var item_name: String = str(entry.get("name", ""))
		var amount: int = int(entry.get("amount", 0))
		var sell_price: int = int(entry.get("sell_price", 0))

		var row := HBoxContainer.new()
		var label := Label.new()
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		label.text = "%s x%d (+%d)" % [item_name, amount, sell_price]

		var btn := Button.new()
		btn.text = "Vender 1"
		btn.pressed.connect(func(): _on_sell_pressed(item_id, item_name, sell_price))

		row.add_child(label)
		row.add_child(btn)
		sell_list.add_child(row)

func _on_buy_pressed(item: Dictionary) -> void:
	if GameState.buy_item(item):
		SaveManager.save_game()
		feedback_label.text = "Comprou: %s" % str(item["name"])
	else:
		feedback_label.text = "Pedras Espirituais insuficientes."
	_refresh_shop()

func _on_sell_pressed(item_id: String, item_name: String, sell_price: int) -> void:
	if GameState.sell_item(item_id):
		SaveManager.save_game()
		feedback_label.text = "Vendeu 1x %s (+%d Pedras)" % [item_name, sell_price]
	else:
		feedback_label.text = "Não foi possível vender o item."
	_refresh_shop()
