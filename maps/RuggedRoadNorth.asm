RuggedRoadNorth_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, RuggedRoadNorthFixBridgeCallback

	def_warp_events
	warp_event 10,  5, SNOWTOP_MOUNTAIN_INSIDE, 1
	warp_event 18, 16, HIDDEN_CAVE_GROTTO, 1

	def_coord_events

	def_bg_events
	bg_event 18, 15, BGEVENT_JUMPSTD, cavegrotto, HIDDENGROTTO_RUGGED_ROAD_NORTH
	bg_event 25,  8, BGEVENT_ITEM + RARE_BONE, EVENT_RUGGED_ROAD_NORTH_HIDDEN_RARE_BONE

	def_object_events
	object_event  6, 11, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBattleGirlMei, -1
	object_event 23, 9, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << DAY) | (1 << NITE), 0, OBJECTTYPE_SCRIPT, 0, RuggedRoadNorthHikerScript, -1
	object_event 22, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, (1 << MORN) | (1 << EVE), 0, OBJECTTYPE_SCRIPT, 0, RuggedRoadNorthHikerScript, -1
	object_event 25, 10, SPRITE_FIREBREATHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, RuggedRoadNorthFirebreatherScript, -1
	object_event 23, 10, SPRITE_CAMPFIRE, SPRITEMOVEDATA_POKEMON, 0, 0, (1 << EVE) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RuggedRoadNorthCampfireText, -1
	itemball_event  4,  4, X_ATTACK, 1, EVENT_RUGGED_ROAD_NORTH_X_ATTACK
	itemball_event 26,  4, HYPER_POTION, 1, EVENT_RUGGED_ROAD_NORTH_HYPER_POTION
	smashrock_event  5,  8

RuggedRoadNorthFixBridgeCallback:
	callasm .RuggedRoadSouthFixBridge
	endcallback

.RuggedRoadSouthFixBridge:
	ld hl, wPrevWarp
	ld a, [hli]
	dec a ; warp 1?
	jr nz, .not_coming_from_hidden_grotto
	assert wPrevWarp + 1 == wPrevMapGroup
	ld a, [hli]
	cp GROUP_HIDDEN_CAVE_GROTTO
	jr nz, .not_coming_from_hidden_grotto
	assert wPrevMapGroup + 1 == wPrevMapNumber
	ld a, [hl]
	cp MAP_HIDDEN_CAVE_GROTTO
	jr nz, .not_coming_from_hidden_grotto
	xor a ; overhead
	jr .got_scene

.not_coming_from_hidden_grotto
	ld hl, wPrevWarp
	ld a, [hli]
	dec a ; warp 1?
	ret nz
	assert wPrevWarp + 1 == wPrevMapGroup
	ld a, [hli]
	cp GROUP_SNOWTOP_MOUNTAIN_INSIDE
	ret nz
	assert wPrevMapGroup + 1 == wPrevMapNumber
	ld a, [hl]
	cp MAP_SNOWTOP_MOUNTAIN_INSIDE
	ret nz
	ld a, $1 ; underfoot
.got_scene
	ld [wWalkingOnBridge], a
	ld [wRuggedRoadSouthSceneID], a ; setscene a
	ret

GenericTrainerBattleGirlMei:
	generictrainer BATTLE_GIRL, MEI, EVENT_BEAT_BATTLE_GIRL_MEI, .SeenText, .BeatenText

	text "Esforzarse un poco"
	line "más cada día."

	para "Así es como yo"
	line "entreno."
	done

.SeenText:
	text "Entrenar en sitios"
	line "tan duros como"
	cont "este es esencial"

	para "para sacar lo"
	line "mejor de ti."
	done

.BeatenText:
	text "Ya veo que has"
	line "entrenado mucho."
	done

RuggedRoadNorthHikerScript:
	checkevent EVENT_GOT_OVAL_STONE_FROM_RUGGED_ROAD
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem OVAL_STONE, iffalse_endtext
	setevent EVENT_GOT_OVAL_STONE_FROM_RUGGED_ROAD
	jumpthisopenedtext

.Text2:
	text "Cuando llegues a"
	line "la cima, ¡dale las"
	cont "gracias a tu"

	para "piedra de la"
	line "suerte!"
	done

.Text1:
	text "Para llegar a la"
	line "cima de una dura"
	cont "montaña,"

	para "no basta solo con"
	line "tu habilidad."

	para "¡La suerte también"
	line "tiene que estar de"
	cont "tu lado!"

	para "Encontré esta"
	line "Piedra Oval y creo"
	cont "que da suerte."

	para "¡Toma, para ti!"
	done

RuggedRoadNorthFirebreatherScript:
	checktime (1 << EVE) | (1 << NITE)
	iftrue_jumptextfaceplayer .FireText
	jumpthistextfaceplayer

	text "Uf… Uf…"

	para "Recoger leña para"
	line "la hoguera de esta"
	cont "noche agota,"

	para "pero, sin ella,"
	line "acabaría hecho un"
	cont "Antiderretir."
	done

.FireText:
	text "Uf… Uf…"

	para "Mantener viva esta"
	line "hoguera agota,"

	para "pero, sin ella,"
	line "acabaría hecho un"
	cont "Antiderretir."
	done

RuggedRoadNorthCampfireText:
	text "La hoguera arde"
	line "con calma."
	done
