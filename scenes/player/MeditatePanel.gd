extends Control

@onready var vbox: VBoxContainer = $MarginContainer/VBoxContainer
@onready var status_label: Label = vbox.get_node("StatusLabel")
@onready var feedback_label: Label = vbox.get_node("FeedbackLabel")

func _ready() -> void:
	_refresh_ui()
	feedback_label.text = ""

	vbox.get_node("BtnMeditate").pressed.connect(_on_meditate_pressed)
	vbox.get_node("BackButton").pressed.connect(
		func(): get_tree().change_scene_to_file("res://scenes/PlayerStats.tscn")
	)

func _on_meditate_pressed() -> void:
	var result: Dictionary = GameState.meditate_all()
	var spent_elem: int = int(result.get("spent_elemental", 0))
	var spent_train: int = int(result.get("spent_training", 0))

	if spent_elem > 0 or spent_train > 0:
		SaveManager.save_game()
		feedback_label.text = "Convertido: +%d XP Interno (-%d Elem) | +%d XP Externo (-%d Treino)" % [
			int(result.get("gained_internal", 0)),
			spent_elem,
			int(result.get("gained_external", 0)),
			spent_train,
		]
	else:
		feedback_label.text = "Sem XP elemental ou de treino acumulado para meditar."

	_refresh_ui()

func _refresh_ui() -> void:
	var rates: Dictionary = GameState.get_current_rates()
	var int_pct: int = int(round(float(rates.get("internal_rate", 1.0)) * 100.0))
	var ext_pct: int = int(round(float(rates.get("external_rate", 1.0)) * 100.0))

	status_label.text = """Método atual: %s
Taxas: Interno %d%% | Externo %d%%

XP Elemental (pílulas): %d
XP Interno: %d / %d (%s)

XP de Treino (combate/treino): %d
XP Externo: %d / %d (%s)""" % [
		GameState.cultivation_method,
		int_pct,
		ext_pct,
		GameState.elemental_xp,
		GameState.internal_xp, GameState.internal_xp_max, GameState.internal_realm,
		GameState.training_xp,
		GameState.external_xp, GameState.external_xp_max, GameState.external_realm,
	]
