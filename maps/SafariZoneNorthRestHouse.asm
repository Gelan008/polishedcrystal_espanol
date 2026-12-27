SafariZoneNorthRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_NORTH, 7
	warp_event  3,  7, SAFARI_ZONE_NORTH, 7

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  5,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  6,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  7,  1, BGEVENT_READ, PokemonJournalKogaScript

	def_object_events
	object_event  2,  1, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleErikandsara1, -1
	object_event  3,  1, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleErikandsara2, -1

GenericTrainerCoupleErikandsara1:
	generictrainer COUPLE, ERIKANDSARA1, EVENT_BEAT_COUPLE_ERIK_AND_SARA, .SeenText, .BeatenText

	text "Erik: Antes me"
	line "perdía siempre en"
	cont "la Zona Safari."

	para "Ahora es nuestro"
	line "rincón tranquilo"
	cont "favorito."
	done

.SeenText:
	text "Erik: ¡¿Has dado"
	line "con nuestro rincón"
	cont "secreto?!"
	done

.BeatenText:
	text "Erik: Ya no es tan"
	line "secreto…"
	done

GenericTrainerCoupleErikandsara2:
	generictrainer COUPLE, ERIKANDSARA2, EVENT_BEAT_COUPLE_ERIK_AND_SARA, .SeenText, .BeatenText

	text "Sara: Nuestra"
	line "primera cita fue"
	cont "en la Zona Safari."

	para "¡Ya han pasado"
	line "tres años!"
	done

.SeenText:
	text "Sara: ¡¿Has dado"
	line "con nuestro rincón"
	cont "secreto?!"
	done

.BeatenText:
	text "Sara: Ya no es tan"
	line "secreto…"
	done
