Route20_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 70,  9, SEAFOAM_ISLANDS_1F, 1
	warp_event 62,  5, SEAFOAM_ISLANDS_1F, 4

	def_coord_events

	def_bg_events
	bg_event 69, 11, BGEVENT_JUMPTEXT, CinnabarGymSignText
	bg_event 65,  7, BGEVENT_JUMPTEXT, SeafoamIslandsSignText
	bg_event 21, 11, BGEVENT_ITEM + STARDUST, EVENT_ROUTE_20_HIDDEN_STARDUST

	def_object_events
	object_event 99, 10, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfNicole, -1
	object_event 78, 13, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfLori, -1
	object_event 32,  4, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfMayu, -1
	object_event 62, 14, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSwimmerfLeona, -1
	object_event  8,  6, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermCameron, -1
	object_event 77,  3, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermLuis, -1
	object_event 88,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermElmo, -1
	object_event 18, 12, SPRITE_PICNICKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPicnickerCheyenne, -1
	object_event 25, 14, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerPicnickerAdrian, -1
	object_event 13, 14, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperPedro, -1
	object_event 46,  9, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBird_keeperBert, -1
	object_event 69,  5, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperErnie, -1
	itemball_event 72,  3, BIG_PEARL, 1, EVENT_ROUTE_20_BIG_PEARL
	object_event -4, 10, SPRITE_BLUE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BLUE_IN_CINNABAR
	itemball_event -2, -2, MAGMARIZER, 1, EVENT_CINNABAR_ISLAND_MAGMARIZER

GenericTrainerSwimmerfNicole:
	generictrainer SWIMMERF, NICOLE, EVENT_BEAT_SWIMMERF_NICOLE, SwimmerfNicoleSeenText, SwimmerfNicoleBeatenText

	text "Nadar ejercita"
	line "todo el cuerpo."
	cont "¡Es muy sano!"
	done

SwimmerfNicoleSeenText:
	text "Me siento más"
	line "ligera en el agua."
	done

SwimmerfNicoleBeatenText:
	text "¡Oh, no!"
	done

GenericTrainerSwimmerfLori:
	generictrainer SWIMMERF, LORI, EVENT_BEAT_SWIMMERF_LORI, SwimmerfLoriSeenText, SwimmerfLoriBeatenText

	text "Surf ya no es el"
	line "único movimiento"
	cont "MO de agua."
	done

SwimmerfLoriSeenText:
	text "¡Tienes muchas"
	line "Medallas!"
	cont "¡Tengamos un buen"
	cont "combate!"
	done

SwimmerfLoriBeatenText: ; text > text
	text "¡No!"
	done

GenericTrainerSwimmerfMayu:
	generictrainer SWIMMERF, MAYU, EVENT_BEAT_SWIMMERF_MAYU, .SeenText, .BeatenText

	text "¡Estaba intentando"
	line "ver cuánto tiempo"
	cont "aguantaba bajo el"
	cont "agua sin aire!"
	done

.SeenText:
	text "¿Mmph? ¿Mmmph"
	line "mmmmphh?"

	para "¡Mmmmph"
	line "mmmmmppphh!"
	done

.BeatenText:
	text "¡Puah!"
	done

GenericTrainerSwimmerfLeona:
	generictrainer SWIMMERF, LEONA, EVENT_BEAT_SWIMMERF_LEONA, .SeenText, .BeatenText

	text "Tus #mon…"
	line "¿sigues la moda al"
	cont "formar equipos?"
	done

.SeenText:
	text "¡Llevo mi mejor"
	line "bañador y a mis"
	cont "mejores #mon!"
	done

.BeatenText:
	text "¡Ohhh!"
	done

GenericTrainerSwimmermCameron:
	generictrainer SWIMMERM, CAMERON, EVENT_BEAT_SWIMMERM_CAMERON, SwimmermCameronSeenText, SwimmermCameronBeatenText

	text "Aparte del mar,"
	line "también nado en"
	cont "lagos y ríos."
	done

SwimmermCameronSeenText:
	text "Supongo que no se"
	line "puede ir a nado"
	cont "hasta Johto."
	done

SwimmermCameronBeatenText:
	text "¡Aaaay!"
	done

GenericTrainerSwimmermLuis:
	generictrainer SWIMMERM, SWIMMERM_LUIS, EVENT_BEAT_SWIMMERM_LUIS, .SeenText, .BeatenText

	text "¡La próxima vez me"
	line "pondré mi bañador"
	cont "de gala!"
	done

.SeenText:
	text "¡Hoy me he puesto"
	line "mi mejor bañador!"
	done

.BeatenText:
	text "Ni con mi mejor"
	line "bañador he podido"
	cont "ganar."
	done

GenericTrainerSwimmermElmo:
	generictrainer SWIMMERM, ELMO, EVENT_BEAT_SWIMMERM_ELMO, .SeenText, .BeatenText

	text "Tal vez debería"
	line "volver a la pesca…"
	done

.SeenText:
	text "Antes me pescaba."

	para "¡Pero me gusta"
	line "tanto nadar que"
	cont "siempre voy en"
	cont "bañador!"
	done

.BeatenText: ; text > text
	text "Glup…"
	done

GenericTrainerPicnickerCheyenne:
	generictrainer PICNICKER, CHEYENNE, EVENT_BEAT_PICNICKER_CHEYENNE, .SeenText, .BeatenText

	text "¡Junto a mis"
	line "#mon no me"
	cont "duele perder!"
	done

.SeenText:
	text "De pequeña solo"
	line "jugaba dentro de"
	cont "casa."

	para "¡Ahora me encanta"
	line "jugar fuera con"
	cont "los #mon!"
	done

.BeatenText:
	text "¡Argh!"
	done

GenericTrainerPicnickerAdrian:
	generictrainer PICNICKER, ADRIAN, EVENT_BEAT_PICNICKER_ADRIAN, .SeenText, .BeatenText

	text "¡Aunque perdí, me"
	line "lo pasé en grande!"
	done

.SeenText:
	text "¿Llevas prisa?"
	line "¿Una pausa para un"
	cont "combate rápido?"
	done

.BeatenText:
	text "Aaaah… se acabó."
	done

GenericTrainerCamperPedro:
	generictrainer CAMPER, PEDRO, EVENT_BEAT_CAMPER_PEDRO, .SeenText, .BeatenText

	text "Si tienes frío,"
	line "¡acurrúcate con un"
	cont "#mon caliente!"
	done

.SeenText:
	text "¿Alguna vez has"
	line "ido de acampada"
	cont "con #mon?"
	done

.BeatenText:
	text "¡Qué fuerte eres!"
	done

GenericTrainerBird_keeperBert:
	generictrainer BIRD_KEEPER, BERT, EVENT_BEAT_BIRD_KEEPER_BERT, .SeenText, .BeatenText

	text "¡Gran combate!"
	line "¡Tengo la piel de"
	cont "gallina!"
	done

.SeenText:
	text "¡Por fin! ¡Alguien"
	line "con quien da gusto"
	cont "luchar!"
	done

.BeatenText:
	text "¡Luché con todas"
	line "mis fuerzas!"
	done

GenericTrainerBird_keeperErnie:
	generictrainer BIRD_KEEPER, ERNIE, EVENT_BEAT_BIRD_KEEPER_ERNIE, .SeenText, .BeatenText

	text "¡Tienes un brillo"
	line "muy especial!"
	done

.SeenText:
	text "¡Oye! ¿Lucharías"
	line "contra mí?"
	done

.BeatenText:
	text "Ha sido muy"
	line "impresionante."
	done

CinnabarGymSignText:
	text "Islas Espuma"

	para "¿Qué pone en este"
	line "aviso…?"

	para "Gimnasio de Isla"
	line "Canela"
	cont "Líder: Blaine"
	done

SeafoamIslandsSignText:
	text "Islas Espuma"
	done
