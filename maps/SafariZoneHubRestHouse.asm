SafariZoneHubRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_HUB, 9
	warp_event  3,  7, SAFARI_ZONE_HUB, 9

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  5,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  6,  1, BGEVENT_READ, PokemonJournalKogaScript
	bg_event  7,  1, BGEVENT_READ, PokemonJournalKogaScript

	def_object_events
	object_event  2,  3, SPRITE_BURGLAR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBurglarPierce, -1

GenericTrainerBurglarPierce:
	generictrainer BURGLAR, PIERCE, EVENT_BEAT_BURGLAR_PIERCE, .SeenText, .BeatenText

	text "De todas formas,"
	line "aquí no hay nada"
	cont "que valga la pena"
	cont "robar."
	done

.SeenText:
	text "¡Eh!"
	line "¡Largo de aquí!"
	cont "¡Este es mi"
	cont "territorio!"
	done

.BeatenText:
	text "¡Lo siento!"
	done

PokemonJournalKogaScript:
	setflag ENGINE_READ_KOGA_JOURNAL
	jumpthistext

	text "Revista #mon"

	para "Edición Especial:"
	line "¡Koga, del Alto"
	cont "Mando!"

	para "Se dice que Koga"
	line "posee grandes"
	cont "conocimientos de"
	cont "medicina."

	para "Incluso elabora"
	line "sus remedios para"
	cont "curar a sus"
	cont "#mon."
	done
