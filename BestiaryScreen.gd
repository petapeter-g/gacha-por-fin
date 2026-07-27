extends Control

@onready var grid: GridContainer = $VBox/Scroll/Grid
@onready var back_btn: Button = $VBox/BackBtn

func _ready() -> void:
	back_btn.pressed.connect(func(): SceneManager.goto("menu"))
	for enemy_id in EnemyDatabase.all_enemies.keys():
		grid.add_child(_make_card(enemy_id))

func _make_card(enemy_id: String) -> Control:
	var data: CharacterData = EnemyDatabase.get_enemy(enemy_id)
	var seen: bool = SaveSystem.bestiary_seen.has(enemy_id)

	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(150, 190)

	var sprite := TextureRect.new()
	sprite.custom_minimum_size = Vector2(96, 96)
	sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	if seen:
		var tex_path := "res://assets/sprites/%s.png" % enemy_id
		if ResourceLoader.exists(tex_path):
			sprite.texture = load(tex_path)
		sprite.modulate = Color(1, 1, 1, 1)
	else:
		sprite.modulate = Color(0, 0, 0, 1) # silueta negra sin datos
	box.add_child(sprite)

	var name_label := Label.new()
	name_label.text = data.display_name if seen else "???"
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(name_label)

	var lore_label := Label.new()
	lore_label.text = data.lore if seen else "Encuéntralo en una mazmorra para revelar su ficha."
	lore_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	lore_label.custom_minimum_size = Vector2(140, 0)
	lore_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(lore_label)

	return box
