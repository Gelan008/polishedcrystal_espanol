Route1_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10,  1, ROUTE_1_VIRIDIAN_GATE, 3

	def_coord_events

	def_bg_events
	bg_event  9, 27, BGEVENT_JUMPTEXT, Route1SignText

	def_object_events
	object_event  6, 12, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSchoolboyDanny, -1
	object_event 17, 14, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSchoolboySherman, -1
	object_event 16, 21, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCooltrainermFrench, -1
	object_event 11, 25, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCooltrainerfQuinn, -1
	fruittree_event  5,  7, FRUITTREE_ROUTE_1, FIGY_BERRY, PAL_NPC_BROWN

GenericTrainerSchoolboyDanny:
	generictrainer SCHOOLBOY, DANNY, EVENT_BEAT_SCHOOLBOY_DANNY, SchoolboyDannySeenText, SchoolboyDannyBeatenText

	text "Entre entrenadores"
	line "es normal luchar"
	cont "siempre que nos"
	cont "cruzamos."
	done

GenericTrainerSchoolboySherman:
	generictrainer SCHOOLBOY, SHERMAN, EVENT_BEAT_SCHOOLBOY_SHERMAN, SchoolboyShermanSeenText, SchoolboyShermanBeatenText

	text "Debería anotar"
	line "todos mis fallos"
	cont "de hoy."
	done

GenericTrainerCooltrainermFrench:
	generictrainer COOLTRAINERM, FRENCH, EVENT_BEAT_COOLTRAINERM_FRENCH, CooltrainermFrenchSeenText, CooltrainermFrenchBeatenText

	text "¡Ha sido un gran"
	line "combate! ¿No"
	cont "crees?"
	done

GenericTrainerCooltrainerfQuinn:
	generictrainer COOLTRAINERF, QUINN, EVENT_BEAT_COOLTRAINERF_QUINN, CooltrainerfQuinnSeenText, CooltrainerfQuinnBeatenText

	text "Qué fuerte eres."

	para "Se nota que has"
	line "entrenado duro."
	done

SchoolboyDannySeenText:
	text "¡Al cruzarnos hay"
	line "que combatir!"
	done

SchoolboyDannyBeatenText:
	text "¡Otra derrota!"
	done

SchoolboyShermanSeenText:
	text "¡Vengo a practicar"
	line "tras las clases!"
	done

SchoolboyShermanBeatenText:
	text "Revisaré la"
	line "teoría."
	done

CooltrainermFrenchSeenText:
	text "¡Eh, tú!"

	para "¡Buscaba a alguien"
	line "como tú!"
	done

CooltrainermFrenchBeatenText:
	text "¡Qué fuerza!"
	done

CooltrainerfQuinnSeenText:
	text "¿Luchamos?"
	done

CooltrainerfQuinnBeatenText:
	text "K.O. total…"
	done

Route1SignText:
	text "Ruta 1"

	para "Pueblo Paleta -"
	line "Ciudad Verde"
	done
