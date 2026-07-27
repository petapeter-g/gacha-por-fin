# Aldrethia — Gacha RPG Pixel-Art

Godot 4.x · GDScript · Target: Android (Play Store)

## Cómo importar
1. Abre Godot 4.3+, "Import" → selecciona `project.godot`.
2. Todos los sistemas core están registrados como **autoload** (ver `[autoload]` en `project.godot`), accesibles desde cualquier script sin instanciar.

## Flujo de pantallas
Tutorial → Menú → Gacha / Mazmorra (elegir etapa → elegir party → batalla → resultados → historia) / Roster / Inventario / Bestiario / Tienda / Misiones Diarias

## Estructura
```
scripts/
  characters/   -> CharacterData, CharacterDatabase (5 héroes), EnemyDatabase (8 bestias)
  gacha/        -> GachaSystem: pity soft/hard, 50/50 featured
  combat/       -> CombatUnit, CombatSystem: turnos, fórmula de daño, skills
  progression/  -> ProgressionSystem: nivel de cuenta, desbloqueos
  dungeon/      -> DungeonData (8 etapas), DailyQuestData, ShopData, MaterialData
  autoload/     -> SaveSystem, SceneManager, SoundManager, BattleContext
  ui/           -> un script por pantalla (.tscn en /scenes)
assets/
  sprites/      -> personajes y bestias (PNG con transparencia real)
  backgrounds/  -> fondos por pantalla/bioma
  story/        -> viñetas de historia (una por etapa completada)
  sfx/          -> sonidos generados por síntesis
  theme/        -> tema visual global
.github/workflows/build.yml -> compila el APK en GitHub Actions (sin PC)
```

## Sistemas implementados
- Gacha con pity, roster persistente, sprite del personaje al tirar
- Combate por turnos con animaciones (entrada, lunge, parpadeo, espadazo/mordisco)
- 8 etapas de mazmorra con enemigos, fondos y música de partículas propios
- Selección manual de party, tope de nivel de personaje = nivel de cuenta
- Economía: oro + 4 tiers de materiales, tienda, misiones diarias
- Bestiario que se rellena solo al encontrar enemigos
- Guardado automático en `user://savegame.json`
- Historia narrativa tras ganar cada mazmorra

## Notas legales (recordatorio)
Antes de publicar en Play Store: mostrar las tasas de drop dentro del juego (obligatorio). Revisar si tu región/mercado objetivo restringe loot boxes con dinero real (ej. Bélgica las prohíbe).
