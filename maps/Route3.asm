Route3_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route3FlyPoint

	def_warp_events
	warp_event 68,  5, MOUNT_MOON_1F, 1
	warp_event 59,  5, ROUTE_3_CABLE_CAR_GATE, 1

	def_coord_events

	def_bg_events
	bg_event 63, 19, BGEVENT_JUMPTEXT, Route3MtMoonSquareSignText
	bg_event 11, 21, BGEVENT_ITEM + MOON_STONE, EVENT_ROUTE_3_HIDDEN_MOON_STONE
	bg_event  8, 19, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event  8, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event  9, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 12, 19, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 14, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 15, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText

	def_object_events
	object_event 12, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerYoungsterRegis, -1
	object_event 17,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerYoungsterJimmy, -1
	object_event 25,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerYoungsterWarren, -1
	object_event 30, 16, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFirebreatherOtis, -1
	object_event 60, 14, SPRITE_FIREBREATHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFirebreatherBurt, -1
	object_event 44, 12, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBlackbeltManford, -1
	object_event 52, 22, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBlackbeltAnder, -1
	object_event 38, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerBruce, -1
	object_event 61, 23, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerHikerDwight, -1
	object_event 14, 16, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoZacandjen1, -1
	object_event 15, 16, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoZacandjen2, -1
	itemball_event 36, 18, BIG_ROOT, 1, EVENT_ROUTE_3_BIG_ROOT

Route3FlyPoint:
	setflag ENGINE_FLYPOINT_MT_MOON
	endcallback

GenericTrainerYoungsterRegis:
	generictrainer YOUNGSTER, REGIS, EVENT_BEAT_YOUNGSTER_REGIS, .SeenText, .BeatenText

	text "Debo entrenar más."
	done

.SeenText:
	text "¡Llámame el Chico"
	line "Pantalones Cortos!"
	done

.BeatenText:
	text "Más bien…"
	line "Chico Fracaso…"
	done

GenericTrainerYoungsterJimmy:
	generictrainer YOUNGSTER, JIMMY, EVENT_BEAT_YOUNGSTER_JIMMY, .SeenText, .BeatenText

	text "Llevo pantalón"
	line "corto todo el año."

	para "Es mi filosofía de"
	line "la moda."
	done

.SeenText:
	text "¡Corro como el"
	line "viento!"
	done

.BeatenText:
	text "¡Por los aires!"
	done

GenericTrainerYoungsterWarren:
	generictrainer YOUNGSTER, WARREN, EVENT_BEAT_YOUNGSTER_WARREN, .SeenText, .BeatenText

	text "Me daba miedo"
	line "luchar contra ti…"
	done

.SeenText:
	text "No sé muy bien qué"
	line "debería hacer…"
	done

.BeatenText:
	text "Sabía que iba a"
	line "perder…"
	done

GenericTrainerFirebreatherOtis:
	generictrainer FIREBREATHER, OTIS, EVENT_BEAT_FIREBREATHER_OTIS, .SeenText, .BeatenText

	text "Si llueve, cuesta"
	line "un montón hacer"
	cont "fuego."
	done

.SeenText:
	text "¡Hace un clima"
	line "tan bueno como"
	cont "siempre!"
	done

.BeatenText:
	text "Hace sol, pero"
	line "estoy empapado…"
	done

GenericTrainerFirebreatherBurt:
	generictrainer FIREBREATHER, BURT, EVENT_BEAT_FIREBREATHER_BURT, .SeenText, .BeatenText

	text "¡Soy el mejor"
	line "tragafuegos de"
	cont "Kanto!"

	para "Pero no el mejor"
	line "entrenador…"
	done

.SeenText:
	text "¡Mirad qué gran"
	line "espectáculo!"
	done

.BeatenText:
	text "¡Uf! ¡Cómo quema!"
	done

GenericTrainerBlackbeltManford:
	generictrainer BLACKBELT_T, MANFORD, EVENT_BEAT_BLACKBELT_MANFORD, .SeenText, .BeatenText

	text "¡Seguro que te"
	line "entrenó un maestro"
	cont "famoso!"
	done

.SeenText:
	text "¡Para un momento"
	line "y lucha conmigo!"
	done

.BeatenText:
	text "Me venciste…"
	done

GenericTrainerBlackbeltAnder:
	generictrainer BLACKBELT_T, ANDER, EVENT_BEAT_BLACKBELT_ANDER, .SeenText, .BeatenText

	text "¿Has venido desde"
	line "Johto?"

	para "¡Debes de ser muy"
	line "tenaz!"
	done

.SeenText:
	text "¡Ven a luchar!"
	done

.BeatenText:
	text "Lo lograste…"
	done

GenericTrainerHikerBruce:
	generictrainer HIKER, BRUCE, EVENT_BEAT_HIKER_BRUCE, .SeenText, .BeatenText

	text "¡Toca cargar la"
	line "Mochila otra vez!"
	done

.SeenText:
	text "¡La Mochila se me"
	line "clava mucho!"

	para "¡Descansaré con un"
	line "buen combate!"
	done

.BeatenText:
	text "Bah."
	done

GenericTrainerHikerDwight:
	generictrainer HIKER, DWIGHT, EVENT_BEAT_HIKER_DWIGHT, .SeenText, .BeatenText

	text "Saludar a alguien"
	line "que no conoces…"

	para "¡Eso es lo mejor"
	line "de la montaña!"
	done

.SeenText:
	text "¡Paz!"

	para "Al toparte con lo"
	line "desconocido en la"
	cont "montaña,"

	para "solo quieres paz,"
	line "¿verdad?"
	done

.BeatenText:
	text "¡Paz, aunque haya"
	line "perdido!"
	done

GenericTrainerAceDuoZacandjen1:
	generictrainer ACE_DUO, ZACANDJEN1, EVENT_BEAT_ACE_DUO_ZAC_AND_JEN, .SeenText, .BeatenText

	text "Zac: Tu futuro"
	line "es prometedor."
	done

.SeenText:
	text "Zac: ¿En serio nos"
	line "quieres retar?"

	para "Para tu edad,"
	line "tienes mucho"
	cont "valor."
	done

.BeatenText:
	text "Zac: No ibas de"
	line "farol…"
	done

GenericTrainerAceDuoZacandjen2:
	generictrainer ACE_DUO, ZACANDJEN2, EVENT_BEAT_ACE_DUO_ZAC_AND_JEN, .SeenText, .BeatenText

	text "Jen: Tengo ganas"
	line "de ver hasta dónde"
	cont "llegarás."
	done

.SeenText:
	text "Jen: ¿Eh? ¿Quieres"
	line "enfrentarte a"
	cont "nosotros? ¡Genial!"
	done

.BeatenText:
	text "Jen: Eres mucho"
	line "más fuerte de lo"
	cont "que pensaba."
	done

Route3MeteoriteText:
	text "¡Nunca había visto"
	line "una piedra así!"

	para "¿Podría ser…"
	line "un meteorito del"
	cont "espacio?"
	done

Route3MtMoonSquareSignText:
	text "Túnel del"
	line "Monte Moon"
	done
