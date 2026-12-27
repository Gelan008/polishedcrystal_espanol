MountMoonSquareCableCarGate_MapScriptHeader:
	def_scene_scripts
	scene_script MountMoonSquareCableCarGateAskEnterScene, SCENE_MOUNTMOONSQUARECABLECARGATE_ASK_ENTER
	scene_script MountMoonSquareCableCarGateLeaveScene, SCENE_MOUNTMOONSQUARECABLECARGATE_LEAVE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, MountMoonSquareCableCarGateMoveReceptionistCallback

	def_warp_events
	warp_event  6, 11, MOUNT_MOON_SQUARE, 2
	warp_event  7, 11, MOUNT_MOON_SQUARE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_TEAL, OBJECTTYPE_SCRIPT, 0, MountMoonSquareCableCarGateReceptionistScript, -1
	object_event 10,  9, SPRITE_HIKER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, MountMoonSquareCableCarGateHikerScript, -1
	object_event  3,  8, SPRITE_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GRAY, OBJECTTYPE_COMMAND, jumptextfaceplayer, MountMoonSquareCableCarGateLadyText, -1
	object_event  5,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  6,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  7,  3, SPRITE_CABLE_CAR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1

	object_const_def
	const MOUNTMOONSQUARECABLECARGATE_RECEPTIONIST

MountMoonSquareCableCarGateMoveReceptionistCallback:
	readmem wCableCarGatesSceneID
	iffalsefwd .Nothing
	moveobject MOUNTMOONSQUARECABLECARGATE_RECEPTIONIST, 7, 4
	turnobject MOUNTMOONSQUARECABLECARGATE_RECEPTIONIST, LEFT
.Nothing
	endcallback

MountMoonSquareCableCarGateLeaveScene:
	sdefer MountMoonSquareCableCarGate_PlayerArrives
MountMoonSquareCableCarGateAskEnterScene:
	end

MountMoonSquareCableCarGate_PlayerArrives:
	follow PLAYER, MOUNTMOONSQUARECABLECARGATE_RECEPTIONIST
	applymovement PLAYER, .LeaveCableCarMovement
	stopfollow
	moveobject ROUTE3CABLECARGATE_RECEPTIONIST, 6, 6
	setscene SCENE_MOUNTMOONSQUARECABLECARGATE_ASK_ENTER
	end

.LeaveCableCarMovement:
	step_down
	step_down
	step_down
	step_end

MountMoonSquareCableCarGateReceptionistScript:
	faceplayer
	opentext
	writetext .ReadyToGoDownText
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
	setmapscene ROUTE_3_CABLE_CAR_GATE, SCENE_ROUTE3CABLECARGATE_LEAVE
	warpfacing DOWN, ROUTE_3_CABLE_CAR_GATE, 6, 4
	end

.ReadyToGoDownText:
	text "El teleférico está"
	line "listo para bajar."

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
	step_right
	turn_head_left
	step_end

MountMoonSquareCableCarGateHikerScript:
	checkevent EVENT_GOT_EJECT_PACK_FROM_MOUNT_MOON_SQUARE
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem EJECT_PACK, iffalse_endtext
	setevent EVENT_GOT_EJECT_PACK_FROM_MOUNT_MOON_SQUARE
	jumpthisopenedtext

.Text2:
	text "Si a tu #mon le"
	line "bajan las"
	cont "características,"

	para "esa Mochila Escape"
	line "lo sacará volando"
	cont "del combate."
	done

.Text1:
	text "Cuando subí al"
	line "Monte Moon por"
	cont "primera vez,"

	para "en la cima solo"
	line "había aire puro de"
	cont "montaña."

	para "Ahora el"
	line "teleférico me baja"
	cont "en un periquete."

	para "Ya no voy a"
	line "necesitar esta"
	cont "Mochila Escape."
	done

MountMoonSquareCableCarGateLadyText:
	text "Gracias al"
	line "teleférico, la"
	cont "gente como yo,"

	para "que jamás habría"
	line "podido subir a pie"
	cont "al Monte Moon,"

	para "puede disfrutar de"
	line "esta plaza tan"
	cont "bonita."

	para "¿A que la"
	line "tecnología es muy"
	cont "útil?"
	done
