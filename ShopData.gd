extends RefCounted
class_name ShopData
# Artículos comprables con oro. "type": "material" agrega un material,
# "xp" añade experiencia de cuenta directamente.

const ITEMS := [
	{"id": "wood_pack", "name": "Lote: Madera Encantada x3", "cost": 150, "type": "material", "material": "Madera Encantada", "amount": 3},
	{"id": "stone_pack", "name": "Lote: Piedra Rúnica x2", "cost": 300, "type": "material", "material": "Piedra Rúnica", "amount": 2},
	{"id": "essence_pack", "name": "Esencia del Velo x1", "cost": 500, "type": "material", "material": "Esencia del Velo", "amount": 1},
	{"id": "core_pack", "name": "Núcleo Ancestral x1", "cost": 900, "type": "material", "material": "Núcleo Ancestral", "amount": 1},
	{"id": "xp_tonic", "name": "Tónico de Experiencia (+200 XP)", "cost": 400, "type": "xp", "amount": 200},
]
