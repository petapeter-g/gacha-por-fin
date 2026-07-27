extends RefCounted
class_name DailyQuestData
# Se resetean cada día (ver SaveSystem._check_daily_reset). El "id" es la
# misma clave que se usa como contador en SaveSystem.daily_progress.

const QUESTS := [
	{"id": "win_battle", "desc": "Gana 1 batalla", "target": 1, "gold": 60},
	{"id": "gacha_pull", "desc": "Haz 5 tiradas de gacha", "target": 5, "gold": 90},
	{"id": "level_up", "desc": "Sube de nivel a 1 personaje", "target": 1, "gold": 120},
]
