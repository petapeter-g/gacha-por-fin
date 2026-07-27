extends Node
# Autoload: EnemyDatabase
# Bestias de mazmorra. Reutilizan la clase CharacterData (mismos campos de
# stats/skill que los personajes) pero viven en una tabla separada: nunca
# entran a los pools del GachaScreen, así que no son invocables ni aparecen
# en el Roster del jugador.

var all_enemies: Dictionary = {}

func _ready() -> void:
	_register(_make_lobo())
	_register(_make_ent())
	_register(_make_espectro())
	_register(_make_golem())
	_register(_make_tomo())
	_register(_make_caballero())
	_register(_make_devorador())
	_register(_make_rey_cenizas())

func _register(c: CharacterData) -> void:
	all_enemies[c.id] = c

func get_enemy(id: String) -> CharacterData:
	return all_enemies.get(id, null)

# ---------------- Fichas ----------------

func _make_lobo() -> CharacterData:
	var c := CharacterData.new()
	c.id = "lobo_sombrio"
	c.display_name = "Lobo Sombrío"
	c.char_class = CharacterData.CharClass.ASSASSIN
	c.rarity = CharacterData.Rarity.COMMON
	c.base_str = 13; c.base_def = 7; c.base_mag = 1; c.base_vel = 17; c.base_hp = 65
	c.skill_name = "Mordida Rabiosa"
	c.skill_multiplier = 1.3
	c.skill_effect = ""
	c.lore = "Antaño una bestia noble del Bosque Sylvane, corrompida por el Velo hasta perder toda cordura. Caza en jaurías guiado solo por el hambre."
	return c

func _make_ent() -> CharacterData:
	var c := CharacterData.new()
	c.id = "ent_corrupto"
	c.display_name = "Ent Corrompido"
	c.char_class = CharacterData.CharClass.TANK
	c.rarity = CharacterData.Rarity.COMMON
	c.base_str = 15; c.base_def = 20; c.base_mag = 3; c.base_vel = 4; c.base_hp = 140
	c.skill_name = "Zarpazo de Raíces"
	c.skill_multiplier = 1.2
	c.skill_effect = "debuff_def"
	c.lore = "Guardián centenario de las ruinas sylvanas. Sus raíces, antes protectoras, ahora se retuercen buscando arrastrar a los intrusos bajo tierra."
	return c

func _make_espectro() -> CharacterData:
	var c := CharacterData.new()
	c.id = "espectro_grieta"
	c.display_name = "Espectro de la Grieta"
	c.char_class = CharacterData.CharClass.MAGE
	c.rarity = CharacterData.Rarity.RARE
	c.base_str = 4; c.base_def = 6; c.base_mag = 20; c.base_vel = 15; c.base_hp = 80
	c.skill_name = "Alarido del Vacío"
	c.skill_multiplier = 1.2
	c.skill_effect = "freeze"
	c.lore = "Un alma atrapada en el instante exacto de la Fractura Arcana, condenada a repetir su último grito por toda la eternidad."
	return c

func _make_golem() -> CharacterData:
	var c := CharacterData.new()
	c.id = "golem_forja"
	c.display_name = "Gólem de Forja"
	c.char_class = CharacterData.CharClass.TANK
	c.rarity = CharacterData.Rarity.RARE
	c.base_str = 18; c.base_def = 26; c.base_mag = 2; c.base_vel = 5; c.base_hp = 170
	c.skill_name = "Muro de Hierro"
	c.skill_multiplier = 0.0
	c.skill_effect = "buff_def"
	c.lore = "Autómata forjado por los enanos de Kharn Dur para defender sus minas. Sigue funcionando mucho después de que sus creadores cayeran."
	return c

func _make_tomo() -> CharacterData:
	var c := CharacterData.new()
	c.id = "tomo_viviente"
	c.display_name = "Tomo Viviente"
	c.char_class = CharacterData.CharClass.MAGE
	c.rarity = CharacterData.Rarity.RARE
	c.base_str = 3; c.base_def = 9; c.base_mag = 24; c.base_vel = 11; c.base_hp = 90
	c.skill_name = "Maldición Arcana"
	c.skill_multiplier = 1.3
	c.skill_effect = "debuff_def"
	c.lore = "Un grimorio prohibido de la Academia Arcana que absorbió tanta magia oscura que despertó voluntad propia. Devora conocimiento para sobrevivir."
	return c

func _make_caballero() -> CharacterData:
	var c := CharacterData.new()
	c.id = "caballero_caido"
	c.display_name = "Caballero Caído"
	c.char_class = CharacterData.CharClass.WARRIOR
	c.rarity = CharacterData.Rarity.RARE
	c.base_str = 22; c.base_def = 16; c.base_mag = 2; c.base_vel = 12; c.base_hp = 150
	c.skill_name = "Golpe del Juramento Roto"
	c.skill_multiplier = 0.6
	c.skill_effect = "crit_boost"
	c.lore = "Un caballero de Vaelmoor que traicionó su juramento durante el sitio de la fortaleza. Ni la muerte lo liberó de su deshonra."
	return c

func _make_devorador() -> CharacterData:
	var c := CharacterData.new()
	c.id = "devorador_velo"
	c.display_name = "Devorador del Velo"
	c.char_class = CharacterData.CharClass.MAGE
	c.rarity = CharacterData.Rarity.LEGENDARY
	c.base_str = 10; c.base_def = 14; c.base_mag = 26; c.base_vel = 16; c.base_hp = 200
	c.skill_name = "Consumir Esencia"
	c.skill_multiplier = 1.3
	c.skill_effect = "freeze"
	c.lore = "Una entidad nacida directamente del Velo, sin forma fija. Se alimenta de la energía vital de quienes se acercan demasiado a las grietas."
	return c

func _make_rey_cenizas() -> CharacterData:
	var c := CharacterData.new()
	c.id = "rey_cenizas"
	c.display_name = "Rey de las Cenizas"
	c.char_class = CharacterData.CharClass.WARRIOR
	c.rarity = CharacterData.Rarity.LEGENDARY
	c.base_str = 28; c.base_def = 22; c.base_mag = 10; c.base_vel = 14; c.base_hp = 260
	c.skill_name = "Juicio de Ceniza"
	c.skill_multiplier = 0.7
	c.skill_effect = "crit_boost"
	c.lore = "El último monarca de un reino consumido por su propia ambición de dominar el Velo. Gobierna sobre un trono de escombros que él mismo provocó."
	return c
