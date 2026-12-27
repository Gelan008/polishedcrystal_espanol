EusinesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, EusinesHouseEusineCallback

	def_warp_events
	warp_event  2,  7, CELADON_CITY, 14
	warp_event  3,  7, CELADON_CITY, 14

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_EUSINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonEusine, EVENT_EUSINES_HOUSE_EUSINE
	object_event  5,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EusinesHouseGrampsScript, -1

	object_const_def
	const EUSINESHOUSE_EUSINE

EusinesHouseEusineCallback:
	special UpdateEusineVisibility
	endcallback

CeladonEusine:
	special UpdateEusineVisibility
	ifnotequal EUSINE_RESEARCHING, .Gone
	faceplayer
	opentext
	writetext CeladonEusineText1
	promptbutton
	special SpecialBeastsCheck
	iffalsefwd .NoBeasts

.HoOh:
	writetext EusineLeavesCeladonText
	waitbutton
	closetext
	setevent EVENT_EUSINE_LEFT_CELADON
	special UpdateEusineVisibility
	readvar VAR_FACING
	ifnotequal UP, .PathClear
	applymovement PLAYER, .PlayerStepsAsideMovement
.PathClear:
	applymovement EUSINESHOUSE_EUSINE, .EusineLeavesMovement
	disappear EUSINESHOUSE_EUSINE
	playsound SFX_EXIT_BUILDING
	waitsfx
	end

.NoBeasts:
	writetext EusineNoBeastsText
	waitbutton
	closetext
	checkflag ENGINE_PLAYER_CAUGHT_RAIKOU
	iftruefwd .OwnRaikou
	showtext EusineShowsRaikouText
	reanchormap
	pokepic RAIKOU
	cry RAIKOU
	waitbutton
	closepokepic
	setmonval RAIKOU
	special SpecialSeenMon
.OwnRaikou
	checkflag ENGINE_PLAYER_CAUGHT_ENTEI
	iftruefwd .OwnEntei
	showtext EusineShowsEnteiText
	reanchormap
	pokepic ENTEI
	cry ENTEI
	waitbutton
	closepokepic
	setmonval ENTEI
	special SpecialSeenMon
.OwnEntei
	checkflag ENGINE_PLAYER_CAUGHT_SUICUNE
	iftruefwd .OwnSuicune
	showtext EusineShowsSuicuneText
	reanchormap
	pokepic SUICUNE
	cry SUICUNE
	waitbutton
	closepokepic
	setmonval SUICUNE
	special SpecialSeenMon
.OwnSuicune
	jumpthistext

	text "Si capturas al"
	line "menos a uno,"
	cont "espero tu aviso."

	para "¡Cuento contigo,"
	line "<PLAYER>!"
	done

.Gone:
	disappear EUSINESHOUSE_EUSINE
	end

.PlayerStepsAsideMovement:
	step_left
	turn_head_right
	step_end

.EusineLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_end

EusinesHouseGrampsScript:
	special UpdateEusineVisibility
	ifequalfwd EUSINE_RESEARCHING, .Home
	ifequalfwd EUSINE_SEARCHING, .Searching
	ifequalfwd EUSINE_TRAVELING, .AfterFarewell
	jumpthistextfaceplayer

	text "Mi nieto Eusine"
	line "está en otra"
	cont "aventura."

	para "Se fue a visitar"
	line "la Torre Hojalata"
	cont "en Ciudad Iris."
	done

.Home:
	jumpthistextfaceplayer

	text "¡Mi nieto ha"
	line "vuelto a casa!"
	cont "¡Estoy muy feliz!"
	done

.Searching:
	jumpthistextfaceplayer

	text "Mi nieto Eusine"
	line "está en Johto,"
	cont "buscando a Suicune"
	cont "por todas partes."

	para "¡Yo le enseñé"
	line "todo acerca de los"
	cont "#mon"
	cont "legendarios!"
	done

.AfterFarewell:
	checkevent EVENT_DECO_ABRA_DOLL
	iftrue_jumptextfaceplayer EusinesHouseGrampsEusineTravelingWorldText
	faceplayer
	opentext
	writetext EusinesHouseGrampsThankYouGiftText
	waitbutton
	writetext ReceivedAbraDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext AbraDollSentHomeText
	setevent EVENT_DECO_ABRA_DOLL
	waitbutton
	closetext
	end

ReceivedAbraDollText:
	text "<PLAYER> recibió"
	line "el Muñeco Abra."
	done

AbraDollSentHomeText:
	text "El Muñeco Abra se"
	line "envió a casa."
	done

CeladonEusineText1:
	text "Eusine: ¡Hola!"

	para "He vuelto de"
	line "visita a mi"
	cont "pueblo natal."

	para "Ha pasado un"
	line "buen tiempo."
	done

EusineLeavesCeladonText:
	text "<PLAYER>, ¿te has"
	line "enterado?"

	para "Hay rumores de un"
	line "#mon arcoíris"
	cont "en la Torre"
	cont "Hojalata."

	para "Ya he curado a mi"
	line "equipo, así que me"
	cont "voy a Ciudad Iris."

	para "¡Nos vemos,"
	line "<PLAYER>!"
	done

EusineNoBeastsText:
	text "Oh, por cierto,"
	line "<PLAYER>."

	para "¿Has capturado ya"
	line "a los perros"
	cont "legendarios?"

	para "………………"

	para "Ya veo…"

	para "Toma mis notas de"
	line "investigación."
	done

EusineShowsRaikouText:
	text "Este es Raikou:"
	done

EusineShowsEnteiText:
	text "Este es Entei:"
	done

EusineShowsSuicuneText:
	text "Y este es,"
	line "por supuesto,"
	cont "Suicune:"
	done

EusinesHouseGrampsThankYouGiftText:
	text "Llamó mi nieto"
	line "Eusine."

	para "Le va muy bien."
	line "¡Me alegro por él!"

	para "¡Gracias por venir"
	line "a verme, <PLAYER>!"

	para "Toma esto como"
	line "muestra de mi gran"
	cont "agradecimiento."
	done

EusinesHouseGrampsEusineTravelingWorldText:
	text "Eusine viaja por"
	line "todo el mundo."

	para "¡Estoy muy"
	line "orgulloso de él!"
	done
