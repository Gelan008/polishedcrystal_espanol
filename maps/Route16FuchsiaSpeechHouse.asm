Route16FuchsiaSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_16_NORTH, 1
	warp_event  3,  7, ROUTE_16_NORTH, 1

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, picturebookshelf

	def_object_events
	object_event  2,  3, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16FuchsiaSpeechHouseSuperNerdText, -1
	object_event  5,  4, SPRITE_LADY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route16FuchsiaSpeechHouseLadyScript, -1

Route16FuchsiaSpeechHouseSuperNerdText:
	text "Si bajas por el"
	line "Camino de Bicis,"

	para "acabarás llegando"
	line "a Ciudad Fucsia."
	done

Route16FuchsiaSpeechHouseLadyScript:
	checkevent EVENT_GOT_BLUNDRPOLICY_FROM_ROUTE_16_NORTH
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem BLUNDRPOLICY, iffalse_endtext
	setevent EVENT_GOT_BLUNDRPOLICY_FROM_ROUTE_16_NORTH
	jumpthisopenedtext

.Text2:
	text "La celebridad que"
	line "vivía aquí…"

	para "¿Adónde habrá"
	line "ido?"
	done

.Text1:
	text "La celebridad que"
	line "vivía aquí se mudó"
	cont "hace tres años."

	para "Pero se dejó este"
	line "objeto aquí."
	done
