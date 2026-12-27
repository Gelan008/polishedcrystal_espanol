RuinsOfAlphOutside_MapScriptHeader:
	def_scene_scripts
	scene_script RuinsOfAlphOutsideOpenSinjohChamberScene, SCENE_RUINSOFALPHOUTSIDE_OPEN_SINJOH_CHAMBER
	scene_const SCENE_RUINSOFALPHOUTSIDE_GET_UNOWN_DEX

	def_callbacks
	callback MAPCALLBACK_TILES, RuinsofAlphOutsideTileScript
	callback MAPCALLBACK_OBJECTS, RuinsOfAlphOutsideScientistCallback

	def_warp_events
	warp_event 11, 17, RUINS_OF_ALPH_HO_OH_CHAMBER, 1
	warp_event 19,  5, RUINS_OF_ALPH_KABUTO_CHAMBER, 1
	warp_event 11, 29, RUINS_OF_ALPH_OMANYTE_CHAMBER, 1
	warp_event 19, 31, RUINS_OF_ALPH_AERODACTYL_CHAMBER, 1
	warp_event 15, 18, RUINS_OF_ALPH_ENTRANCE_CHAMBER, 1
	warp_event 16, 18, RUINS_OF_ALPH_ENTRANCE_CHAMBER, 2
	warp_event 23, 17, RUINS_OF_ALPH_RESEARCH_CENTER, 1
	warp_event  6, 17, UNION_CAVE_B1F_NORTH, 1
	warp_event  6, 29, UNION_CAVE_B1F_NORTH, 2
	warp_event 15,  1, ROUTE_36_RUINS_OF_ALPH_GATE, 3
	warp_event 27, 22, ROUTE_32_RUINS_OF_ALPH_GATE, 1
	warp_event 27, 23, ROUTE_32_RUINS_OF_ALPH_GATE, 2
	warp_event 11, 11, RUINS_OF_ALPH_SINJOH_CHAMBER, 1
	warp_event 27, 36, HIDDEN_CAVE_GROTTO, 1

	def_coord_events
	coord_event 15, 20, SCENE_RUINSOFALPHOUTSIDE_GET_UNOWN_DEX, RuinsOfAlphOutsideScientistScene

	def_bg_events
	bg_event 20, 12, BGEVENT_JUMPTEXT, RuinsOfAlphOutsideMysteryChamberSignText
	bg_event 14, 19, BGEVENT_JUMPTEXT, RuinsOfAlphOutsideMysteriousHallSignText
	bg_event 13,  5, BGEVENT_JUMPTEXT, RuinsOfAlphSignText
	bg_event 25, 21, BGEVENT_JUMPTEXT, RuinsOfAlphSignText
	bg_event 22, 18, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterSignText
	bg_event 25, 11, BGEVENT_JUMPTEXT, RuinsOfAlphAdvancedTipsSignText
	bg_event 11, 11, BGEVENT_IFNOTSET, MapRuinsofAlphOutsideSealedCaveSign
	bg_event  8,  3, BGEVENT_ITEM + RARE_CANDY, EVENT_RUINS_OF_ALPH_OUTSIDE_HIDDEN_RARE_CANDY
	bg_event  9, 34, BGEVENT_ITEM + NUGGET, EVENT_RUINS_OF_ALPH_OUTSIDE_HIDDEN_NUGGET
	bg_event 19, 23, BGEVENT_ITEM + BIG_MUSHROOM, EVENT_RUINS_OF_ALPH_OUTSIDE_HIDDEN_BIG_MUSHROOM
	bg_event 27, 35, BGEVENT_JUMPSTD, cavegrotto, HIDDENGROTTO_RUINS_OF_ALPH

	def_object_events
	object_event 16, 20, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphOutsideScientistScript, EVENT_RUINS_OF_ALPH_OUTSIDE_SCIENTIST
	object_event 23, 19, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RUINS_OF_ALPH_OUTSIDE_SCIENTIST_CLIMAX
	object_event  9, 18, SPRITE_PSYCHIC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPsychicNathan, -1
	object_event  9, 33, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSuperNerdStan, -1
	object_event 14, 23, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphOutsideFisherScript, EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_FISHER
	object_event 17, 10, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphOutsideYoungster2Script, EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	object_event 19, 21, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphOutsideYoungster1Script, EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	itemball_event  6,  9, HYPER_POTION, 1, EVENT_RUINS_OF_ALPH_OUTSIDE_HYPER_POTION
	smashrock_event  4,  4
	smashrock_event  4,  9
	smashrock_event  5,  8
	smashrock_event  9,  3
	smashrock_event 10,  2
	smashrock_event 12,  3

	object_const_def
	const RUINSOFALPHOUTSIDE_SCIENTIST1
	const RUINSOFALPHOUTSIDE_SCIENTIST2

RuinsOfAlphOutsideOpenSinjohChamberScene:
	checkevent EVENT_DO_RUINS_OF_ALPH_CLIMAX
	iffalsefwd .End
	sdefer RuinsOfAlphOutsideOpenSinjohChamberScript
.End
	end

RuinsOfAlphOutsideOpenSinjohChamberScript:
	showtext RuinsofAlphScientistClimax1Text
	follow RUINSOFALPHOUTSIDE_SCIENTIST2, PLAYER
	applymovement RUINSOFALPHOUTSIDE_SCIENTIST2, RuinsofAlphScientistClimaxApproachMovementData
	stopfollow
	showemote EMOTE_SHOCK, RUINSOFALPHOUTSIDE_SCIENTIST2, 15
	turnobject RUINSOFALPHOUTSIDE_SCIENTIST2, RIGHT
	showtext RuinsofAlphScientistClimax2Text
	applymovement RUINSOFALPHOUTSIDE_SCIENTIST2, RuinsofAlphScientistClimaxLeaveMovementData
	disappear RUINSOFALPHOUTSIDE_SCIENTIST2
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	clearevent EVENT_DO_RUINS_OF_ALPH_CLIMAX
	setevent EVENT_RUINS_OF_ALPH_CLIMAX_DONE
	end

RuinsofAlphOutsideTileScript:
	checkevent EVENT_DOOR_OPENED_IN_RUINS_OF_ALPH
	iffalsefwd .locked
	changeblock 10, 10, $2b
.locked
	endcallback

RuinsOfAlphOutsideScientistCallback:
	checkflag ENGINE_UNOWN_DEX
	iftruefwd .NoScientist
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftruefwd .MaybeScientist
	sjumpfwd .NoScientist

.MaybeScientist:
	readvar VAR_UNOWNCOUNT
	ifgreater $0, .YesScientist
	sjumpfwd .NoScientist

.YesScientist:
	appear RUINSOFALPHOUTSIDE_SCIENTIST1
	setscene SCENE_RUINSOFALPHOUTSIDE_GET_UNOWN_DEX
	endcallback

.NoScientist:
	disappear RUINSOFALPHOUTSIDE_SCIENTIST1
	setscene SCENE_RUINSOFALPHOUTSIDE_OPEN_SINJOH_CHAMBER
	endcallback

RuinsOfAlphOutsideScientistScene:
RuinsOfAlphOutsideScientistScript:
	faceobject RUINSOFALPHOUTSIDE_SCIENTIST1, PLAYER
	faceobject PLAYER, RUINSOFALPHOUTSIDE_SCIENTIST1
	showtext RuinsOfAlphOutsideScientistText
	playmusic MUSIC_SHOW_ME_AROUND
	follow RUINSOFALPHOUTSIDE_SCIENTIST1, PLAYER
	applymovement RUINSOFALPHOUTSIDE_SCIENTIST1, RuinsOfAlphOutsideScientistWalkToLabMovement
	disappear RUINSOFALPHOUTSIDE_SCIENTIST1
	stopfollow
	applyonemovement PLAYER, step_up
	setmapscene RUINS_OF_ALPH_RESEARCH_CENTER, SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX
	warpcheck
	end

RuinsOfAlphOutsideFisherScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_RUINS_COWARD
	iftrue_jumpopenedtext RuinsOfAlphOutsideFisherText2
	setevent EVENT_TALKED_TO_RUINS_COWARD
	writetext RuinsOfAlphOutsideFisherText1
	promptbutton
	jumpthisopenedtext

RuinsOfAlphOutsideFisherText2:
	text "¡Las ruinas tienen"
	line "un gran secreto!"

	para "… O eso creo…"
	done

RuinsOfAlphOutsideYoungster1Script:
	jumpthistextfaceplayer

	text "Hay muchas formas"
	line "de Unown, y las"
	cont "usamos para crear"
	cont "mensajes secretos."
	done

RuinsOfAlphOutsideYoungster2Script:
	showtextfaceplayer RuinsOfAlphOutsideYoungster2Text
	turnobject LAST_TALKED, RIGHT
	end

GenericTrainerPsychicNathan:
	generictrainer PSYCHIC_T, NATHAN, EVENT_BEAT_PSYCHIC_NATHAN, PsychicNathanSeenText, PsychicNathanBeatenText

	text "Me gusta meditar"
	line "aquí."
	done

GenericTrainerSuperNerdStan:
	generictrainer SUPER_NERD, STAN, EVENT_BEAT_SUPER_NERD_STAN, SuperNerdStanSeenText, SuperNerdStanBeatenText

	text "Las ruinas datan"
	line "de hace unos"
	cont "1500 años."

	para "Nadie sabe quién"
	line "las construyó."

	para "Ni si sus estatuas"
	line "tienen algún tipo"
	cont "de significado."

	para "Todo esto es un"
	line "gran misterio…"
	done
	
RuinsOfAlphOutsideScientistWalkToLabMovement:
rept 7
	step_right
endr
rept 3
	step_up
endr
	step_end

RuinsofAlphScientistClimaxApproachMovementData:
	step_down
rept 4
	step_left
endr
rept 7
	step_up
endr
rept 8
	step_left
endr
	turn_head_up
	step_end

RuinsofAlphScientistClimaxLeaveMovementData:
	step_up
rept 7
	step_right
endr
	step_end

RuinsOfAlphOutsideScientistText:
	text "¿Mmm? Eso es una"
	line "#dex, ¿no?"
	cont "¿Puedo verla?"

	para "Hay muchísimas"
	line "clases de #mon."

	para "¿Eh? ¿Y esto qué"
	line "es?"

	para "¿Qué #mon es"
	line "este?"

	para "Se parece a las"
	line "extrañas letras de"
	cont "las ruinas."

	para "Si esos dibujos"
	line "son #mon, debe"
	cont "de haber muchos"
	cont "más."

	para "¡Ya sé! Déjame que"
	line "actualice tu"
	cont "#dex. ¡Sígueme!"
	done

SuperNerdStanSeenText:
	text "¿Qué quieres? ¡No"
	line "me molestes, estoy"
	cont "estudiando!"
	done

SuperNerdStanBeatenText:
	text "Perdón… Me frustra"
	line "no entender bien"
	cont "todo esto…"
	done

PsychicNathanSeenText:
	text "Mmm… Este lugar es"
	line "muy extraño."
	done

PsychicNathanBeatenText: ; text > text
	text "…"
	done

RuinsOfAlphOutsideMysteryChamberSignText:
	text "Cámara de paneles"
	line "de piedra"
	done

RuinsOfAlphOutsideMysteriousHallSignText:
	text "Sala Misteriosa"

	para "Tengan cuidado con"
	line "los agujeros."
	done

RuinsOfAlphSignText:
	text "Ruinas Alfa"
	line "Bienvenidos todos"
	done

RuinsOfAlphResearchCenterSignText:
	text "Ruinas Alfa"
	line "Centro de Inv."

	para "Especialistas en"
	line "las Ruinas Alfa"
	done

RuinsOfAlphAdvancedTipsSignText:
	text "¡Consejo Avanzado!"

	para "¡La #dex es una"
	line "gran herramienta!"

	para "¡El mapa muestra"
	line "un icono amarillo"
	cont "si hay un #mon"
	cont "justo donde estás!"
	done

MapRuinsofAlphOutsideSealedCaveSign:
	dw EVENT_DOOR_OPENED_IN_RUINS_OF_ALPH
	jumpthistext

	text "Hay una hendidura"
	line "en la roca con"
	cont "forma de puerta."
	done

RuinsOfAlphOutsideFisherText1:
	text "Al explorar las"
	line "ruinas, sentimos"
	cont "algo muy extraño."

	para "¡Nos asustamos y"
	line "salimos huyendo!"

	para "Ten mucho cuidado"
	line "tú también."
	done


RuinsOfAlphOutsideYoungster2Text:
	text "D… E… L… A… N… T…"
	line "E… Mmm…"

	para "¿Qué?"

	para "¡Estoy descifrando"
	line "este mensaje!"
	done

RuinsofAlphScientistClimax1Text:
	text "Parece que ese"
	line "ruido vino de por"
	cont "aquí…"
	done

RuinsofAlphScientistClimax2Text:
	text "¡Increíble!"

	para "¡Había otra cámara"
	line "oculta aquí todo"
	cont "este tiempo!"

	para "¡Podríamos pasar"
	line "años estudiándola!"

	para "… Aunque ese sismo"
	line "fue muy fuerte."

	para "¿Se habrá abierto"
	line "otra cámara muy"
	cont "lejos de aquí?"

	para "¡Tengo que ir a"
	line "contárselo a mis"
	cont "compañeros!"
	done
