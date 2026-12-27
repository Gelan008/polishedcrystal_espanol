OlivineLighthouse4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 13,  3, OLIVINE_LIGHTHOUSE_3F, 1
	warp_event  3,  5, OLIVINE_LIGHTHOUSE_5F, 2
	warp_event  9,  7, OLIVINE_LIGHTHOUSE_5F, 3
	warp_event  9,  5, OLIVINE_LIGHTHOUSE_3F, 3
	warp_event 16,  9, OLIVINE_LIGHTHOUSE_3F, 6
	warp_event 17,  9, OLIVINE_LIGHTHOUSE_3F, 7
	warp_event  8,  3, OLIVINE_LIGHTHOUSE_3F, 8
	warp_event  9,  3, OLIVINE_LIGHTHOUSE_3F, 9
	warp_event 16,  7, OLIVINE_LIGHTHOUSE_5F, 4
	warp_event 17,  7, OLIVINE_LIGHTHOUSE_5F, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  7, 14, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSailorKent, -1
	object_event 11,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerLassConnie, EVENT_OLIVINE_LIGHTHOUSE_JASMINE

GenericTrainerLassConnie:
	generictrainer LASS, CONNIE, EVENT_BEAT_LASS_CONNIE, LassConnieSeenText, LassConnieBeatenText

	text "Es comprensible."

	para "Cualquiera se"
	line "preocupa si su"
	cont "#mon enferma."

	para "Rezaré por este"
	line "#mon para que"
	cont "Yasmina vuelva al"
	cont "Gimnasio."
	done

TrainerSailorKent:
	trainer SAILOR, KENT, EVENT_BEAT_SAILOR_KENT, SailorKentSeenText, SailorKentBeatenText, 0, SailorKentScript, TRAINERPAL_DARK_SAILOR

SailorKentScript:
	endifjustbattled
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftrue_jumptextfaceplayer SailorKentFinalText
	jumpthistextfaceplayer

	text "Hablando de males,"
	line "oí que hay una"
	cont "gran Farmacia en"
	cont "Ciudad Orquídea."
	done

SailorKentSeenText:
	text "Yasmina debe de"
	line "estar preocupada"
	cont "por este #mon."

	para "¡Últimamente ni"
	line "siquiera sonríe!"
	done

SailorKentBeatenText:
	text "A mí tampoco me"
	line "sale sonreír…"
	done

SailorKentFinalText:
	text "El #mon de aquí"
	line "ya está bien."

	para "¡La Farmacia de"
	line "Orquídea ha hecho"
	cont "honor a su fama!"
	done

LassConnieSeenText:
	text "Yasmina es la"
	line "Líder de Gimnasio"
	cont "de esta ciudad."

	para "¡Haré que vuelva"
	line "conmigo!"

	para "¡Que nadie ose"
	line "interponerse en"
	cont "mi camino!"
	done

LassConnieBeatenText:
	text "¡Aaaay! ¡Mis"
	line "#mon!"
	done
