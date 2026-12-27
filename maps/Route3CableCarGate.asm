Route3CableCarGate_MapScriptHeader:
	def_scene_scripts
	scene_script Route3CableCarGateAskEnterScene, SCENE_ROUTE3CABLECARGATE_ASK_ENTER
	scene_script Route3CableCarGateLeaveScene, SCENE_ROUTE3CABLECARGATE_LEAVE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route3CableCarGateMoveReceptionistCallback

	def_warp_events
	warp_event  6, 11, ROUTE_3, 2
	warp_event  7, 11, ROUTE_3, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_TEAL, OBJECTTYPE_SCRIPT, 0, Route3CableCarGateReceptionistScript, -1
	object_event  3, 10, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route3CableCarGateNurseScript, -1
	object_event 11, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route3CableCarGatePokefanMText, -1
	object_event  1,  8, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route3CableCarGateYoungsterText, -1
	object_event  5,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  6,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  7,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1

	object_const_def
	const ROUTE3CABLECARGATE_RECEPTIONIST

Route3CableCarGateMoveReceptionistCallback:
	readmem wCableCarGatesSceneID
	iffalsefwd .Nothing
	moveobject ROUTE3CABLECARGATE_RECEPTIONIST, 5, 4
	turnobject ROUTE3CABLECARGATE_RECEPTIONIST, RIGHT
.Nothing
	endcallback

Route3CableCarGateLeaveScene:
	sdefer Route3CableCarGate_PlayerArrives
Route3CableCarGateAskEnterScene:
	end

Route3CableCarGate_PlayerArrives:
	follow PLAYER, ROUTE3CABLECARGATE_RECEPTIONIST
	applymovement PLAYER, .LeaveCableCarMovement
	stopfollow
	moveobject ROUTE3CABLECARGATE_RECEPTIONIST, 6, 6
	setscene SCENE_ROUTE3CABLECARGATE_ASK_ENTER
	end

.LeaveCableCarMovement:
	step_down
	step_down
	step_down
	step_end

Route3CableCarGateReceptionistScript:
	faceplayer
	opentext
	writetext .ReadyToGoUpText
	yesorno
	iffalse_jumpopenedtext .AnotherTimeText
	writetext .StepThisWayText
	waitbutton
	closetext
	follow ROUTE3CABLECARGATE_RECEPTIONIST, PLAYER
	applymovement ROUTE3CABLECARGATE_RECEPTIONIST, .ApproachCableCarMovement
	stopfollow
	pause 15
	playsound SFX_EXIT_BUILDING
	applyonemovement PLAYER, hide_object
	waitsfx
	disappear PLAYER
	special Special_FadeOutMusic
	special FadeOutPalettes
	pause 15
	special Special_CableCar
	setmapscene MOUNT_MOON_SQUARE_CABLE_CAR_GATE, SCENE_MOUNTMOONSQUARECABLECARGATE_LEAVE
	warpfacing DOWN, MOUNT_MOON_SQUARE_CABLE_CAR_GATE, 6, 4
	end

.ReadyToGoUpText:
	text "El teleférico está"
	line "listo para subir."

	para "¿Quieres montar?"
	done

.AnotherTimeText:
	text "Esperamos verte a"
	line "bordo en otra"
	cont "ocasión."
	done

.StepThisWayText:
	text "Pasa por aquí, por"
	line "favor."
	done

.ApproachCableCarMovement:
	step_up
	step_up
	step_left
	turn_head_right
	step_end

Route3CableCarGateNurseScript:
	faceplayer
	opentext
	checkevent EVENT_INTRODUCED_CABLE_CAR_GATE_NURSE
	iftruefwd .SkipIntro
	writetext .IntroText
	setevent EVENT_INTRODUCED_CABLE_CAR_GATE_NURSE
.SkipIntro
	writetext .HealText
	waitbutton
	closetext
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special HealParty
	pause 60
	special Special_FadeInQuickly
	special RestartMapMusic
	jumpthistext

	text "¡Tus #mon están"
	line "como nuevos!"
	done

.IntroText:
	text "¡Hola!"
	line "Te damos la"
	cont "bienvenida al"
	cont "Centro #m…"

	para "¡Uy! Perdona, es"
	line "la costumbre."

	para "Esto era antes el"
	line "Centro #mon"
	cont "donde trabajaba."

	para "Ahora es una"
	line "estación de"
	cont "teleférico, pero"
	cont "aun así…"
	prompt

.HealText:
	text "Puedo dejar a tus"
	line "#mon en plena"
	cont "forma."
	done

Route3CableCarGatePokefanMText:
	text "Hace unos años"
	line "le vendí a un"
	cont "chico un Magikarp"
	cont "de color raro…"

	para "Creí que estaba"
	line "enfermo, pero era"
	cont "un #mon valioso"
	cont "¡y era variocolor!"

	para "¡Habría ganado un"
	line "montón de dinero!"
	done

Route3CableCarGateYoungsterText:
	text "Hay muchos"
	line "entrenadores en"
	cont "la montaña."

	para "Y también muchos"
	line "#mon salvajes."

	para "¡Nunca sabes qué"
	line "o a quién verás!"
	done
