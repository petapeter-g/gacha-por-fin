extends Control

@onready var list_box: VBoxContainer = $VBox/List
@onready var back_btn: Button = $VBox/BackBtn

func _ready() -> void:
	back_btn.pressed.connect(func(): SceneManager.goto("menu"))
	SaveSystem._check_daily_reset()
	_populate()

func _populate() -> void:
	for child in list_box.get_children():
		child.queue_free()
	for quest in DailyQuestData.QUESTS:
		list_box.add_child(_make_row(quest))

func _make_row(quest: Dictionary) -> Control:
	var id: String = quest["id"]
	var target: int = quest["target"]
	var progress: int = SaveSystem.daily_progress.get(id, 0)
	var claimed: bool = SaveSystem.daily_claimed.has(id)
	var done: bool = progress >= target

	var row := HBoxContainer.new()

	var label := Label.new()
	label.text = "%s (%d/%d)" % [quest["desc"], min(progress, target), target]
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)

	var btn := Button.new()
	if claimed:
		btn.text = "Reclamado"
		btn.disabled = true
	elif done:
		btn.text = "Reclamar +%d oro" % quest["gold"]
		btn.pressed.connect(func():
			if SaveSystem.claim_quest(id, target, quest["gold"]):
				_populate()
		)
	else:
		btn.text = "+%d oro" % quest["gold"]
		btn.disabled = true
	row.add_child(btn)

	return row
