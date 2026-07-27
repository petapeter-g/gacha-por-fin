extends Control

@onready var gold_label: Label = $VBox/GoldLabel
@onready var list_box: VBoxContainer = $VBox/List
@onready var back_btn: Button = $VBox/BackBtn

func _ready() -> void:
	back_btn.pressed.connect(func(): SceneManager.goto("menu"))
	_populate()

func _populate() -> void:
	gold_label.text = "Oro: %d" % SaveSystem.gold
	for child in list_box.get_children():
		child.queue_free()
	for item in ShopData.ITEMS:
		list_box.add_child(_make_row(item))

func _make_row(item: Dictionary) -> Control:
	var row := HBoxContainer.new()

	var label := Label.new()
	label.text = "%s — %d oro" % [item["name"], item["cost"]]
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)

	var btn := Button.new()
	btn.text = "Comprar"
	btn.disabled = SaveSystem.gold < item["cost"]
	btn.pressed.connect(func(): _buy(item))
	row.add_child(btn)

	return row

func _buy(item: Dictionary) -> void:
	if SaveSystem.gold < item["cost"]:
		return
	SaveSystem.gold -= item["cost"]
	if item["type"] == "material":
		SaveSystem.add_material(item["material"], item["amount"])
	elif item["type"] == "xp":
		ProgressionSystem.add_xp(item["amount"])
		SaveSystem.sync_from_progression()
	SaveSystem.save_game()
	SoundManager.play_pull()
	_populate()
