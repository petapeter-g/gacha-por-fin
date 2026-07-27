extends Control

@onready var gacha_btn: Button = $Scroll/Center/VBox/GachaBtn
@onready var battle_btn: Button = $Scroll/Center/VBox/BattleBtn
@onready var roster_btn: Button = $Scroll/Center/VBox/RosterBtn
@onready var inventory_btn: Button = $Scroll/Center/VBox/InventoryBtn
@onready var bestiary_btn: Button = $Scroll/Center/VBox/BestiaryBtn
@onready var shop_btn: Button = $Scroll/Center/VBox/ShopBtn
@onready var quests_btn: Button = $Scroll/Center/VBox/QuestsBtn

func _ready() -> void:
	gacha_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("gacha"))
	battle_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("dungeon"))
	roster_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("roster"))
	inventory_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("inventory"))
	bestiary_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("bestiary"))
	shop_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("shop"))
	quests_btn.pressed.connect(func(): SoundManager.play_click(); SceneManager.goto("daily_quests"))
