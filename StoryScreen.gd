extends Control
# Se muestra solo al ganar una mazmorra: viñeta de historia a pantalla
# completa (el diálogo ya viene dibujado en la imagen) + botones para
# seguir jugando.

@onready var image: TextureRect = $Image
@onready var dungeon_btn: Button = $VBox/DungeonBtn
@onready var menu_btn: Button = $VBox/MenuBtn

func _ready() -> void:
	var stage: Dictionary = BattleContext.current_stage
	var path: String = stage.get("story", "")
	if path != "" and ResourceLoader.exists(path):
		image.texture = load(path)

	dungeon_btn.pressed.connect(func(): SceneManager.goto("dungeon"))
	menu_btn.pressed.connect(func(): SceneManager.goto("menu"))
