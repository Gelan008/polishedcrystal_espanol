PewterCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PewterCityFlyPoint
	callback MAPCALLBACK_CMDQUEUE, PewterCitySetUpPaletteSwap

	def_warp_events
	warp_event 29, 15, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 12, 19, PEWTER_GYM, 1
	warp_event 23, 21, PEWTER_MART, 2
	warp_event 13, 27, PEWTER_POKECENTER_1F, 1
	warp_event  7, 31, PEWTER_SNOOZE_SPEECH_HOUSE, 1
	warp_event 14,  9, PEWTER_MUSEUM_OF_SCIENCE_1F, 1
	warp_event 19,  7, PEWTER_MUSEUM_OF_SCIENCE_1F, 3
	warp_event 15,  9, PEWTER_MUSEUM_OF_SCIENCE_1F, 2

	def_coord_events

	def_bg_events
	bg_event 25, 25, BGEVENT_JUMPTEXT, PewterCitySignText
	bg_event 13, 19, BGEVENT_JUMPTEXT, PewterGymSignText
	bg_event 13, 10, BGEVENT_JUMPTEXT, PewterMuseumOfScienceSignText
	bg_event 33, 21, BGEVENT_JUMPTEXT, PewterCityMtMoonGiftShopSignText
	bg_event 19, 31, BGEVENT_JUMPTEXT, PewterCityTrainerTipsText

	def_object_events
	object_event 22, 13, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 2, 2, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainerFText, -1
	object_event 19, 12, SPRITE_COOL_DUDE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainermText, -1
	object_event 14, 31, SPRITE_CHILD, SPRITEMOVEDATA_WANDER, 2, 2, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityBugCatcherText, -1
	object_event 29, 19, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityGrampsScript, -1
	object_event  6, 15, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 2, 2, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityYoungsterScript, -1
	object_event 30,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GRAY, OBJECTTYPE_SCRIPT, 0, PewterCityPokefanMScript, -1
	object_event  6,  6, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PINK, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityLadyText, -1
	object_event 25, 28, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCitySuperNerdText, -1
	pokemon_event  7,  6, MEOWTH, ALOLAN_FORM, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLACK_LITEGRAY, PewterCityMeowthText, -1
	fruittree_event 26,  5, FRUITTREE_PEWTER_CITY_1, PETAYA_BERRY, PAL_NPC_PINK
	fruittree_event 24,  5, FRUITTREE_PEWTER_CITY_2, APICOT_BERRY, PAL_NPC_BLUE
	object_event 16, 44, SPRITE_BUG_MANIAC, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

PewterCityFlyPoint:
	setflag ENGINE_FLYPOINT_PEWTER
	endcallback

PewterCitySetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 0, 13, PAL_BG_WATER, PAL_BG_WATER, PewterCityMuseumRoofPalettes
	db -1 ; end

PewterCityGrampsScript:
	checkevent EVENT_GOT_OLD_AMBER
	iftrue_jumptextfaceplayer PewterCityGrampsText_GotSilverWing
	faceplayer
	opentext
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem OLD_AMBER, iffalse_endtext
	setevent EVENT_GOT_OLD_AMBER
	endtext

PewterCityYoungsterScript:
	faceplayer
	opentext
	writetext PewterCityYoungsterText1
	waitbutton
	checkflag ENGINE_BOULDERBADGE
	iffalse_endtext
	jumpthisopenedtext

	text "¿Venciste en el"
	line "Gimnasio?"

	para "¡Eres tan fuerte"
	line "como una roca!"
	done

PewterCityPokefanMScript:
	faceplayer
	opentext
	writetext .Text1
	special PlaceMoneyTopRight
	yesorno
	iffalse_jumpopenedtext .Text3
	checkmoney YOUR_MONEY, 300
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	giveitem PEWTERCRUNCH, iffalse_jumpopenedtext .Text4
	waitsfx
	takemoney YOUR_MONEY, 300
	special PlaceMoneyTopRight
	waitsfx
	playsound SFX_TRANSACTION
	writetext .Text2
	promptbutton
	itemnotify
	endtext

.Text1:
	text "¡La especialidad"
	line "de Plateada:"
	cont "¡Rokikos!"

	para "¡Te vendo un"
	line "paquete por 300¥!"
	done

.Text2:
	text "¡Gracias!"
	line "¡Son muy duros,"
	cont "así que cuidado!"
	done

.Text3:
	text "¿Son demasiado"
	line "crujientes para"
	cont "ti?"
	done

.Text4:
	text "¡No tienes espacio"
	line "para llevarlos!"
	done

.NotEnoughMoney:
	jumpthisopenedtext

	text "¡No tienes dinero"
	line "para pagarlos!"
	done

PewterCitySuperNerdText:
	text "Como Ciudad"
	line "Plateada está"
	cont "rodeada de"
	cont "montañas,"

	para "plantamos muchas"
	line "flores para darle"
	cont "más alegría."
	done

PewterCityCooltrainerFText:
	text "Los #mon solo"
	line "tienen dos tipos,"
	cont "pero si tuvieran"
	cont "todos a la vez,"

	para "solo tendrían una"
	line "sola debilidad."

	para "¿Que cuál es?"

	para "¡Los ataques de"
	line "tipo Roca, claro!"
	done

PewterCityCooltrainermText:
	text "Ella cree que los"
	line "#mon Roca lo"
	cont "son todo, pero son"
	cont "los más débiles."

	para "¡Pero no me atrevo"
	line "a decírselo!"
	done

PewterCityBugCatcherText:
	text "Por la noche, los"
	line "Clefairy salen a"
	cont "jugar en el"
	cont "Monte Moon."

	para "Pero no todas las"
	line "noches."
	done

PewterCityGrampsText:
	text "¿Has venido desde"
	line "Johto hasta aquí?"

	para "Qué recuerdos… De"
	line "joven fui a Johto"
	cont "a entrenarme."

	para "Te pareces mucho"
	line "a mi de joven."

	para "Toma. Quiero darte"
	line "este objeto que"
	cont "hallé en Johto."
	done

PewterCityGrampsText_GotSilverWing:
	text "Ir a sitios nuevos"
	line "y conocer a gente"
	cont "nueva…"

	para "¡Esa es la gran"
	line "alegría de viajar!"
	done

PewterCityYoungsterText1:
	text "El Gimnasio de"
	line "Plateada es tan"
	cont "duro como una"
	cont "roca."

	para "¡Ten cuidado ahí"
	line "dentro!"
	done

PewterCityLadyText:
	text "En Ciudad Plateada"
	line "siempre hace"
	cont "fresco."

	para "Es porque está al"
	line "pie del Monte"
	cont "Moon."
	done

PewterCityMeowthText:
	text "Meowth: ¡Miau!"
	done

PewterCitySignText:
	text "Ciudad Plateada"
	line "Ciudad gris como"
	cont "la roca"
	done

PewterGymSignText:
	text "Gimnasio #mon"
	line "de Ciudad Plateada"
	cont "Líder: Brock"

	para "El entrenador más"
	line "fuerte que una"
	cont "roca"
	done

PewterMuseumOfScienceSignText:
	text "Museo de Ciencia"
	line "de Ciudad Plateada"
	done

PewterCityMtMoonGiftShopSignText:
	text "Hay un aviso aquí…"

	para "Tienda de regalos"
	line "del Monte Moon"
	cont "¡Ya abierta!"
	done

PewterCityTrainerTipsText:
	text "Pistas Entrenador"

	para "Con una Cápsula"
	line "Habilidad habrá"
	cont "tendrás más"
	cont "opciones de criar"
	cont "un #mon con una"
	cont "habilidad rara."
	done
