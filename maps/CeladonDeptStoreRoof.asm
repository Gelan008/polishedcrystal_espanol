CeladonDeptStoreRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 17,  2, CELADON_DEPT_STORE_5F, 2

	def_coord_events

	def_bg_events
	bg_event 16,  2, BGEVENT_JUMPTEXT, CeladonDeptStoreRoofDirectoryText

	def_object_events
	object_event 13,  2, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofSuperNerdText, -1
	object_event 16,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 2, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofYoungsterText, -1
	object_event  5,  3, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid1Script, -1
	object_event  8,  2, SPRITE_GAMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid2Script, -1

CeladonDeptStoreRoofGameboyKid1Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "Intercambié a mi"
	line "#mon mientras"
	cont "llevaba una"
	cont "Mejora."
	done

CeladonDeptStoreRoofGameboyKid2Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "¡Bieeen! ¡Por fin"
	line "tengo a Porygon!"

	para "Soy malísima en"
	line "las tragaperras y"
	cont "no podía reunir"
	cont "tantas monedas…"

	para "¡Lo intercambiaré"
	line "con Mejora para"
	cont "hacerlo"
	cont "evolucionar!"
	done

CeladonDeptStoreRoofSuperNerdText:
	text "Una expendedora"
	line "con ruleta de"
	cont "premios…"

	para "Ya no se ven"
	line "de esas."
	done

CeladonDeptStoreRoofYoungsterText:
	text "¡Puedo jugar a"
	line "videojuegos en la"
	cont "segunda planta y"
	cont "luego venir aquí"
	cont "si tengo sed!"

	para "¡Esta tienda es"
	line "genial!"
	done

CeladonDeptStoreRoofDirectoryText:
	text "P5: Plaza de la"
	line "Azotea"
	cont "Máq. Expendedoras"
	done
