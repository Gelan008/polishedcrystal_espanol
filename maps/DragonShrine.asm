DragonShrine_MapScriptHeader:
	def_scene_scripts
	scene_script DragonShrineTakeTestScene, SCENE_DRAGONSHRINE_TAKE_TEST
	scene_const SCENE_DRAGONSHRINE_NOOP

	def_callbacks

	def_warp_events
	warp_event  4, 13, DRAGONS_DEN_B1F, 2
	warp_event  5, 13, DRAGONS_DEN_B1F, 2
	warp_event  4,  1, DRAGONS_DEN_B1F, 3
	warp_event  5,  1, DRAGONS_DEN_B1F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  5, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, DragonShrineElder1Script, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  5, 12, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_DRAGON_SHRINE_CLAIR
	object_event  3,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_PINK, OBJECTTYPE_SCRIPT, 0, KimonoGirlMinaScript, -1
	object_event  2,  8, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, DragonShrineElder2Text, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  7,  8, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, DragonShrineElder3Text, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1

	object_const_def
	const DRAGONSHRINE_ELDER1
	const DRAGONSHRINE_CLAIR
	const DRAGONSHRINE_KIMONO_GIRL

DragonShrineTakeTestScene:
	callasm .CheckUsedBackDoor
	iftruefwd .NoCutscene
	sdefer DragonShrineTestScript
.NoCutscene
	end

.CheckUsedBackDoor:
	ld hl, wPrevWarp
	ld a, [hl]
	dec a
	dec a ; warp 2? (all warps to here are from DragonsDenB1F)
	ldh [hScriptVar], a ; 0/false if used main door (warp 2), nonzero/true if used back door
	ret

DragonShrineTestScript:
	applymovement PLAYER, DragonShrinePlayerWalkInMovement
	applyonemovement DRAGONSHRINE_ELDER1, slow_step_down
	opentext
	writetext DragonShrineElderGreetingText
	promptbutton
.Question1:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	writetext DragonShrineQuestion1Text
	promptbutton
	loadmenu DragonShrineQuestion1_MenuHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .RightAnswer
	ifequalfwd $2, .WrongAnswer
	ifequalfwd $3, .RightAnswer
	end

.Question2:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	writetext DragonShrineQuestion2Text
	promptbutton
	loadmenu DragonShrineQuestion2_MenuHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .RightAnswer
	ifequalfwd $2, .RightAnswer
	ifequalfwd $3, .WrongAnswer
.Question3:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	writetext DragonShrineQuestion3Text
	promptbutton
	loadmenu DragonShrineQuestion3_MenuHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .WrongAnswer
	ifequalfwd $2, .RightAnswer
	ifequalfwd $3, .RightAnswer
.Question4:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	writetext DragonShrineQuestion4Text
	promptbutton
	loadmenu DragonShrineQuestion4_MenuHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .RightAnswer
	ifequalfwd $2, .WrongAnswer
	ifequalfwd $3, .RightAnswer
.Question5:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	writetext DragonShrineQuestion5Text
	promptbutton
	loadmenu DragonShrineQuestion5_MenuHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .WrongAnswer
	ifequalfwd $2, .WrongAnswer
	ifequalfwd $3, .RightAnswer
.RightAnswer:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	iftruefwd .PassedTheTest
	writetext DragonShrineRightAnswerText
	promptbutton
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	iftrue .Question5
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	iftrue .Question4
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .Question3
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .Question2
.WrongAnswer:
	closetext
	turnobject DRAGONSHRINE_ELDER1, RIGHT
	showtext DragonShrineWrongAnswerText1
	turnobject DRAGONSHRINE_ELDER1, DOWN
	showtext DragonShrineWrongAnswerText2
	setevent EVENT_ANSWERED_DRAGON_MASTER_QUIZ_WRONG
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	iftrue .Question5
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	iftrue .Question4
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	iftrue .Question3
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .Question2
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .Question1
.PassedTheTest:
	writetext DragonShrinePassedTestText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	showemote EMOTE_SHOCK, PLAYER, 15
	playmusic MUSIC_CLAIR
	appear DRAGONSHRINE_CLAIR
	waitsfx
	turnobject PLAYER, DOWN
	pause 30
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairWalkInMovement
	turnobject DRAGONSHRINE_CLAIR, LEFT
	turnobject PLAYER, RIGHT
	turnobject DRAGONSHRINE_ELDER1, RIGHT
	showtext DragonShrineClairYouPassedText
	special Special_FadeOutMusic
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairBigStepAwayMovement
	showtext DragonShrineClairThatCantBeText
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairSlowStepAwayMovement
	showtext DragonShrineClairYoureLyingText
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkToClairMovement
	turnobject DRAGONSHRINE_CLAIR, UP
	showtext DragonShrineMustIInformLanceText
	showemote EMOTE_SHOCK, DRAGONSHRINE_CLAIR, 15
	showtext DragonShrineIUnderstandText
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairTwoSlowStepsCloserMovement
	opentext
	writetext DragonShrineHereRisingBadgeText
	waitbutton
	givebadge RISINGBADGE, JOHTO_REGION
	special RestartMapMusic
	specialphonecall SPECIALCALL_MASTERBALL
	setscene SCENE_DRAGONSHRINE_NOOP
	setmapscene DRAGONS_DEN_B1F, SCENE_DRAGONSDENB1F_CLAIR_GIVES_TM
	writetext DragonShrineRisingBadgeExplanationText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkAway1Movement
	turnobject DRAGONSHRINE_CLAIR, UP
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkAway2Movement
	turnobject PLAYER, UP
	showtext DragonShrineElderScoldsClairText
	showtext DragonShrineSpeechlessText
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairWalkOutMovement
	playsound SFX_ENTER_DOOR
	disappear DRAGONSHRINE_CLAIR
	waitsfx
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	end

DragonShrineElder1Script:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue_jumptextfaceplayer DragonShrineComeAgainText
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7
	iftrue_jumptextfaceplayer DragonShrineSymbolicDragonText
	checkevent EVENT_GOT_DRATINI
	iffalsefwd .GiveDratini
	checkevent EVENT_BEAT_RIVAL_IN_MT_MOON
	iftrue_jumptextfaceplayer DragonShrineSilverIsInTrainingText
	jumpthistextfaceplayer

	text "Débora ha"
	line "aprendido una gran"
	cont "lección de ti."

	para "Te lo agradezco"
	line "como su abuelo."
	done

.GiveDratini:
	faceplayer
	opentext
	writetext DragonShrineTakeThisDratiniText
	waitbutton
	checkevent EVENT_ANSWERED_DRAGON_MASTER_QUIZ_WRONG
	iftruefwd .NoExtremeSpeed
	givepoke DRATINI, PLAIN_FORM, 15, SITRUS_BERRY, ULTRA_BALL, EXTREMESPEED
	sjumpfwd .FinishElderScript
.NoExtremeSpeed
	givepoke DRATINI, PLAIN_FORM, 15, SITRUS_BERRY, ULTRA_BALL
.FinishElderScript
	iffalse_jumpopenedtext DragonShrinePartyAndBoxFullText
	setevent EVENT_GOT_DRATINI
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7
	jumpopenedtext DragonShrineSymbolicDragonText

DragonShrineQuestion1_MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 6, 4, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 3 ; items
	db "Aliado@"
	db "Subordinado@"
	db "Amigo@"

DragonShrineQuestion2_MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 3 ; items
	db "Estrategia@"
	db "Entrenamiento@"
	db "Trampas@"

DragonShrineQuestion3_MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 3 ; items
	db "Débil@"
	db "Fuerte@"
	db "Cualquiera@"

DragonShrineQuestion4_MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 3 ; items
	db "Amor@"
	db "Violencia@"
	db "Conocimiento@"

DragonShrineQuestion5_MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 10, 4, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $81 ; flags
	db 3 ; items
	db "Fuertes@"
	db "Débiles@"
	db "Ambos@"

DragonShrinePlayerWalkInMovement:
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	step_end

DragonShrineElderWalkToClairMovement:
	slow_step_right
	slow_step_right
	slow_step_right
	turn_head_down
	step_end

DragonShrineElderWalkAway1Movement:
	slow_step_left
	slow_step_left
	step_end

DragonShrineElderWalkAway2Movement:
	slow_step_left
	turn_head_down
	step_end

DragonShrineClairWalkInMovement:
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	slow_step_up
	step_end

DragonShrineClairBigStepAwayMovement:
	fix_facing
	run_step_right
	step_end

DragonShrineClairSlowStepAwayMovement:
	slow_step_right
	remove_fixed_facing
	step_end

DragonShrineClairTwoSlowStepsCloserMovement:
	slow_step_left
	slow_step_left
	step_end

DragonShrineClairWalkOutMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

DragonShrineElderGreetingText:
	text "Mm… Me alegro de"
	line "verte aquí."

	para "No hace falta"
	line "que expliques"
	cont "a qué vienes."

	para "Te envió Débora,"
	line "¿verdad?"

	para "Esa chica es un"
	line "caso…"

	para "Lo siento, pero"
	line "tengo que ponerte"
	cont "a prueba."

	para "No te preocupes,"
	line "solo tienes que"
	cont "contestar algunas"
	cont "preguntas."

	para "¿Listo?"
	done

DragonShrineQuestion1Text:
	text "¿Qué son para ti"
	line "los #mon?"
	done

DragonShrineQuestion2Text:
	text "¿Qué te ayuda"
	line "a ganar combates?"
	done

DragonShrineQuestion3Text:
	text "¿Contra qué clase"
	line "de entrenador"
	cont "prefieres luchar?"
	done

DragonShrineQuestion4Text:
	text "¿Qué es lo más"
	line "importante para"
	cont "criar #mon?"
	done

DragonShrineQuestion5Text:
	text "#mon fuertes."
	line "#mon débiles."

	para "¿Cuáles son más"
	line "importantes?"
	done

DragonShrinePassedTestText:
	text "Mm… Ya veo…"

	para "Te preocupas mucho"
	line "por tus #mon."

	para "Es encomiable."

	para "¡Esa convicción es"
	line "lo importante!"

	para "<PLAYER>, jamás"
	line "pierdas esa fe."

	para "Te servirá de"
	line "mucho en la Liga"
	cont "#mon."
	done

DragonShrineMustIInformLanceText:
	text "¡Débora!"

	para "¡Tiene destreza y"
	line "un espíritu puro!"

	para "¡Admite tu derrota"
	line "y entrégale la"
	cont "Medalla Dragón!"

	para "…¿O tendré que"
	line "avisar a Lance de"
	cont "lo sucedido?"
	done

DragonShrineElderScoldsClairText:
	text "Débora…"

	para "Piensa en qué es"
	line "lo que te falta a"
	cont "ti y a este joven"
	cont "le sobra tanto."
	done

DragonShrineComeAgainText:
	text "Vuelve a venir,"
	line "si lo deseas."
	done

DragonShrineTakeThisDratiniText:
	text "Mm… Me alegro de"
	line "verte aquí."

	para "Tu llegada es muy"
	line "afortunada."

	para "Toma este Dratini"
	line "en reconocimiento"
	cont "de tu gran valía."
	done

DragonShrinePartyAndBoxFullText:
	text "¿Hm? Tu equipo y"
	line "Caja están llenos."
	done

DragonShrineSymbolicDragonText:
	text "Los #mon Dragón"
	line "son el símbolo de"
	cont "nuestro clan."

	para "Has demostrado ser"
	line "digno de confianza"
	cont "para criar uno."
	done


DragonShrineSilverIsInTrainingText:
	text "Un joven de tu"
	line "edad entrena aquí."

	para "Se parece tanto a"
	line "Débora de joven…"

	para "Resulta un poco"
	line "inquietante…"
	done

DragonShrineWrongAnswerText1:
	text "¿Eh? No te he"
	line "oído bien…"
	done

DragonShrineWrongAnswerText2:
	text "¿Qué habías"
	line "dicho?"
	done

DragonShrineRightAnswerText:
	text "Oh, lo entiendo…"
	done

DragonShrineElder2Text:
	text "Hacía tiempo que"
	line "nadie lograba la"
	cont "aprobación de"
	cont "nuestro Maestro."

	para "De hecho, nadie lo"
	line "hacía desde el"
	cont "Maestro Lance."
	done

DragonShrineElder3Text:
	text "¿Conoces al joven"
	line "Maestro Lance?"

	para "Se parece tanto a"
	line "nuestro Maestro en"
	cont "su juventud."

	para "Lo llevan en"
	line "la sangre."
	done

DragonShrineClairYouPassedText:
	text "¿Y cómo ha ido?"

	para "Supongo que no"
	line "tiene sentido"
	cont "preguntar."

	para "¿Has suspendido?"

	para "…… … …"

	para "…¿Qué? ¿Has"
	line "aprobado?"
	done

DragonShrineClairThatCantBeText:
	text "¡No puede ser!"
	done

DragonShrineClairYoureLyingText:
	text "¡Mientes!"

	para "¡Ni siquiera yo"
	line "he sido aprobada!"
	done

DragonShrineIUnderstandText:
	text "L-lo entiendo…"
	done

DragonShrineHereRisingBadgeText:
	text "Toma, esta es la"
	line "Medalla Dragón…"

	para "¡Date prisa!"
	line "¡Cógela!"
	done

DragonShrineRisingBadgeExplanationText:
	text "La Medalla Dragón"
	line "permite a tus"
	cont "#mon usar"
	cont "Cascada para subir"
	cont "por ellas."

	para "Además, todos los"
	line "#mon te verán"
	cont "como su líder y"
	cont "obedecerán todas"
	cont "tus órdenes."
	done

DragonShrineSpeechlessText:
	text "………………………………"
	done

KimonoGirlMinaScript:
	checkevent EVENT_GOT_ABILITYPATCH_FROM_KIMONO_GIRL_MINA
	iftrue_jumptextfaceplayer .OutroText
	faceplayer
	checkevent EVENT_BEAT_KIMONO_GIRL_MINA
	iftruefwd .Beaten
	checkevent EVENT_BEAT_KIMONO_GIRL_NAOKO
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_KIMONO_GIRL_SAYO
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_KIMONO_GIRL_ZUKI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_KIMONO_GIRL_KUNI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_KIMONO_GIRL_MIKI
	iffalse_jumptext .IntroText
	showtext .SeenText
	winlosstext .BeatenText, 0
	setlasttalked DRAGONSHRINE_KIMONO_GIRL
	loadtrainerwithpal KIMONO_GIRL, MINA, TRAINERPAL_MINA
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_KIMONO_GIRL_MINA
.Beaten:
	opentext
	writetext .AfterText
	promptbutton
	verbosegiveitem ABILITYPATCH, iffalse_jumpopenedtext .BagFullText
	setevent EVENT_GOT_ABILITYPATCH_FROM_KIMONO_GIRL_MINA
	jumpthisopenedtext

.OutroText:
	text "Valió la pena"
	line "venir aquí desde"
	cont "Ciudad Iris."

	para "La Guarida Dragón"
	line "es ideal para"
	cont "entrenar."
	done

.BagFullText:
	text "…Eso es, una"
	line "vez que hagas"
	cont "espacio en tu"
	cont "Mochila."
	done

.IntroText:
	text "Soy una Chica"
	line "Kimono."

	para "¿No has conocido a"
	line "mis cinco primas"
	cont "bailarinas en"
	cont "Iris?"

	para "Avísame si lo"
	line "haces."
	done

.SeenText:
	text "¡Quien más sabe,"
	line "menos habla!"

	para "¡Permíteme retar a"
	line "todos tus #mon!"
	done

.BeatenText:
	text "Oh, qué maravilla"
	line "de entrenador…"
	done

.AfterText:
	text "Eres un grandioso"
	line "entrenador."

	para "¡Eres digno de"
	line "este objeto!"
	done
