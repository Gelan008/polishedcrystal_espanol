LavenderTown_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_LAVENDERTOWN_EXPOSITION
	scene_const SCENE_LAVENDERTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, LavenderTownFlyPoint
	callback MAPCALLBACK_CMDQUEUE, LavenderTownSetUpPaletteSwap

	def_warp_events
	warp_event  5,  7, LAVENDER_POKECENTER_1F, 1
	warp_event  5, 11, MR_FUJIS_HOUSE, 1
	warp_event  3, 15, LAVENDER_TOWN_SPEECH_HOUSE, 1
	warp_event  7, 15, LAVENDER_NAME_RATER, 1
	warp_event  1,  7, LAVENDER_MART, 2
	warp_event 13, 13, SOUL_HOUSE, 1
	warp_event 14,  7, LAV_RADIO_TOWER_1F, 1

	def_coord_events
; TODO:
;	coord_event  8,  5, SCENE_LAVENDERTOWN_EXPOSITION, LavenderTownExpositionTrigger1
;	coord_event  9,  5, SCENE_LAVENDERTOWN_EXPOSITION, LavenderTownExpositionTrigger2
;	coord_event 10,  5, SCENE_LAVENDERTOWN_EXPOSITION, LavenderTownExpositionTrigger3

	def_bg_events
	bg_event 11,  5, BGEVENT_JUMPTEXT, LavenderTownSignText
	bg_event 15,  9, BGEVENT_JUMPTEXT, KantoRadioStationSignText
	bg_event  3, 11, BGEVENT_JUMPTEXT, VolunteerPokemonHouseSignText
	bg_event 15, 15, BGEVENT_JUMPTEXT, SoulHouseSignText

	def_object_events
	object_event 14,  7, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LAVENDER_TOWN_FLEEING_YOUNGSTER
	object_event 12,  9, SPRITE_HIKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownPokefanMText, -1
	object_event  2, 17, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownTeacherText, -1
	object_event 14, 14, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownGrampsText, -1
	object_event  6, 13, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownYoungsterText, -1
	object_event  8, 18, SPRITE_POKEMANIAC, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownSuperNerdText, EVENT_LAVENDER_TOWN_FLEEING_YOUNGSTER ; TODO: EVENT_EXORCISED_LAV_RADIO_TOWER
	object_event  9, 19, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownCooltrainerFText, EVENT_LAVENDER_TOWN_FLEEING_YOUNGSTER ; TODO: EVENT_EXORCISED_LAV_RADIO_TOWER
	object_event 11, 17, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownRockerText, EVENT_LAVENDER_TOWN_FLEEING_YOUNGSTER ; TODO: EVENT_EXORCISED_LAV_RADIO_TOWER
	object_event 14,  1, SPRITE_CABLE_CAR, SPRITEMOVEDATA_RADIO_DISH, 0, 0, -1, PAL_NPC_COPY_BG_GRAY, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 15,  1, SPRITE_CABLE_CAR, SPRITEMOVEDATA_RADIO_DISH, 0, 0, -1, PAL_NPC_COPY_BG_GRAY, OBJECTTYPE_COMMAND, end, NULL, -1


	object_const_def
	const LAVENDERTOWN_YOUNGSTER1

LavenderTownFlyPoint:
; TODO: don't set these once the coord_events are done
	setevent EVENT_ROUTE_8_PROTESTORS
	clearevent EVENT_ROUTE_8_KANTO_POKEMON_FEDERATION
	setflag ENGINE_FLYPOINT_LAVENDER
	endcallback

LavenderTownSetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 6, 255, 0, 9, PAL_BG_GREEN, PAL_BG_GREEN, LavenderRadioTowerRoofPalettes
	db -1 ; end

LavenderTownExpositionTrigger1:
	moveobject LAVENDERTOWN_YOUNGSTER1, 14, 8
	showemote EMOTE_SHOCK, PLAYER, 15
	appear LAVENDERTOWN_YOUNGSTER1
	applymovement LAVENDERTOWN_YOUNGSTER1, .ApproachPlayerMovement
	scall LavenderTownSharedExpositionScript
	applymovement LAVENDERTOWN_YOUNGSTER1, .GoAroundPlayerMovement
	sjumpfwd LavenderTownFinishExpositionScript

.ApproachPlayerMovement:
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_up
	big_step_up
	step_end

.GoAroundPlayerMovement:
	step_right
	big_step_up
	step_end

LavenderTownExpositionTrigger2:
	showemote EMOTE_SHOCK, PLAYER, 15
	playsound SFX_ENTER_DOOR
	appear LAVENDERTOWN_YOUNGSTER1
	waitsfx
	applymovement LAVENDERTOWN_YOUNGSTER1, .ApproachPlayerMovement
	scall LavenderTownSharedExpositionScript
	applymovement LAVENDERTOWN_YOUNGSTER1, .GoAroundPlayerMovement
	sjumpfwd LavenderTownFinishExpositionScript

.ApproachPlayerMovement:
	step_down
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_up
	big_step_up
	step_end

.GoAroundPlayerMovement:
	step_right
	big_step_up
	step_end

LavenderTownExpositionTrigger3:
	showemote EMOTE_SHOCK, PLAYER, 15
	playsound SFX_ENTER_DOOR
	appear LAVENDERTOWN_YOUNGSTER1
	waitsfx
	applymovement LAVENDERTOWN_YOUNGSTER1, .ApproachPlayerMovement
	scall LavenderTownSharedExpositionScript
	applymovement LAVENDERTOWN_YOUNGSTER1, .GoAroundPlayerMovement
	sjumpfwd LavenderTownFinishExpositionScript

.ApproachPlayerMovement:
	step_down
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_up
	big_step_up
	step_end

.GoAroundPlayerMovement:
	step_left
	big_step_up
	step_end

LavenderTownSharedExpositionScript:
	playsound SFX_TACKLE
	applymovement LAVENDERTOWN_YOUNGSTER1, .BumpMovement
	jumpthistext

	text "¡A-aa-f-fantasma!"

	para "¡La Torre Radio"
	line "está repleta de"
	cont "monstruos!"

	para "¡Sálvese quien"
	line "pueda!"
	done

.BumpMovement:
	fix_facing
	set_sliding
	jump_step_down
	remove_sliding
	remove_fixed_facing
	step_sleep_8
	step_sleep_8
	step_up
	step_up
	step_end

LavenderTownFinishExpositionScript:
	turnobject PLAYER, UP
	applymovement LAVENDERTOWN_YOUNGSTER1, .LeaveMovement
	disappear LAVENDERTOWN_YOUNGSTER1
	setevent EVENT_ROUTE_8_PROTESTORS
	clearevent EVENT_ROUTE_8_KANTO_POKEMON_FEDERATION
	setflag ENGINE_FLYPOINT_LAVENDER
	setscene SCENE_LAVENDERTOWN_NOOP
	end

.LeaveMovement:
	big_step_up
	big_step_up
	big_step_up
	big_step_up
	big_step_up
	step_end

LavenderTownSignText:
	text "Pueblo Lavanda"

	para "El noble pueblo"
	line "púrpura"
	done

KantoRadioStationSignText:
	text "Torre Radio"
	line "de Kanto"

	para "¡Tus programas"
	line "favoritos en el"
	cont "aire a toda hora!"
	done

VolunteerPokemonHouseSignText:
	text "Casa Voluntarios"
	line "de #mon de"
	cont "Lavanda"
	done

SoulHouseSignText:
	text "Casa de las Almas"

	para "Que las almas de"
	line "los #mon"
	cont "descansen en paz."
	done

LavenderTownPokefanMText:
	text "Menudo edificio,"
	line "¿verdad?"

	para "Es la Torre Radio"
	line "de Kanto."
	done

LavenderTownTeacherText:
	text "Kanto tiene muchos"
	line "programas buenos"
	cont "de radio."
	done

LavenderTownGrampsText:
	text "Viene gente de"
	line "todas partes para"
	cont "honrar a los"
	cont "#mon difuntos."
	done

LavenderTownYoungsterText:
	text "¡Hace falta una"
	line "# Flauta para"
	cont "despertar a un"
	cont "#mon dormido!"

	para "¡Todo entrenador"
	line "debe saberlo!"
	done

LavenderTownSuperNerdText:
	text "¿Volver a la"
	line "Torre Radio?"

	para "¡Debes de estar"
	line "loco!"
	done

LavenderTownCooltrainerFText:
	text "¡La Torre está"
	line "encantada, lo"
	cont "sé!"

	para "¡Tengo mucho"
	line "miedo!"
	done

LavenderTownRockerText:
	text "Creí que trabajar"
	line "en la Torre Radio"
	cont "sería una gran"
	cont "oportunidad…"

	para "¡Pero no pienso"
	line "volver hasta que"
	cont "sea seguro!"
	done
