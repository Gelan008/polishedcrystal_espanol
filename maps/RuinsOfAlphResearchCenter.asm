RuinsOfAlphResearchCenter_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	scene_script RuinsOfAlphResearchCenterGetUnownDexScene, SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RuinsOfAlphResearchCenterScientistCallback

	def_warp_events
	warp_event  4,  7, RUINS_OF_ALPH_OUTSIDE, 7
	warp_event  5,  7, RUINS_OF_ALPH_OUTSIDE, 7

	def_coord_events

	def_bg_events
	bg_event  8,  5, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterAcademicBooksText
	bg_event  5,  4, BGEVENT_READ, MapRuinsofAlphResearchCenterSignpost1Script
	bg_event  9,  1, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterPrinterText_DoesntWork
	bg_event  7,  0, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterProfSilktreePhotoText
	bg_event  1,  3, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterFossilComputerText

	def_object_events
	object_event  6,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist1Script, -1
	object_event  7,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 2, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist2Script, -1
	object_event  4,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist3Script, EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	object_event  0,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist4Script, -1

	object_const_def
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST1
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST2
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST4

RuinsOfAlphResearchCenterScientistCallback:
	checkscene
	ifequalfwd $1, .ShowScientist
	endcallback

.ShowScientist:
	moveobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 5, 7
	appear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	endcallback

RuinsOfAlphResearchCenterGetUnownDexScene:
	sdefer .Script
	end

.Script:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesComputerMovement
	playsound SFX_BOOT_PC
	pause 60
	playsound SFX_SWITCH_POKEMON
	pause 30
	playsound SFX_TALLY
	pause 30
	playsound SFX_TRANSACTION
	pause 30
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	showtext RuinsOfAlphResearchCenterModifiedDexText
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_down
	opentext
	writetext RuinsOfAlphResearchCenterDexUpgradedText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_UNOWN_DEX
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_up
	setscene SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	special RestartMapMusic
	end

RuinsOfAlphResearchCenterScientist3Script:
	faceplayer
	opentext
	checkevent EVENT_RUINS_OF_ALPH_CLIMAX_DONE
	iftruefwd .Conclusion
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .PrinterAvailable
	jumpopenedtext RuinsOfAlphResearchCenterScientist3Text

.Conclusion:
	jumpthisopenedtext

	text "Iremos estudiando"
	line "poco a poco la"
	cont "cámara que se ha"
	cont "abierto."

	para "¡Hay que cuidar"
	line "de no dañar el"
	cont "yacimiento!"
	done

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable
	promptbutton
	setevent EVENT_DECO_UNOWN_DOLL
	writetext GotUnownDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext UnownDollSentText
	promptbutton
	writetext RuinsofAlphResearchCenterScientistRewardText
	promptbutton
	writetext RuinsofAlphResearchCenterScientistInterruptedText
	pause 30
	closetext
	pause 15
	playsound SFX_EMBER
	earthquake 60
	waitsfx
	setevent EVENT_DOOR_OPENED_IN_RUINS_OF_ALPH
	turnobject PLAYER, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST1, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST2, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	showemote EMOTE_SHOCK, RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 15
	faceobject PLAYER, RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	faceobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	showtext RuinsofAlphResearchCenterScientistShockedText
	readvar VAR_FACING
	ifequalfwd UP, .GoAround
	follow RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsofAlphResearchCenterLeave2MovementData
	stopfollow
	sjumpfwd .Continue
.GoAround:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsofAlphResearchCenterScientistStepAsideMovementData
	follow RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_down
	stopfollow
.Continue:
	playsound SFX_EXIT_BUILDING
	disappear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	applyonemovement PLAYER, step_down
	playsound SFX_EXIT_BUILDING
	disappear PLAYER
	special FadeOutPalettes
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	clearevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_SCIENTIST_CLIMAX
	setevent EVENT_DO_RUINS_OF_ALPH_CLIMAX
	pause 15
	warpfacing DOWN, RUINS_OF_ALPH_OUTSIDE, 23, 18
	end

RuinsofAlphResearchCenterScientistStepAsideMovementData:
	step_right
	step_down
	step_end

RuinsofAlphResearchCenterLeave2MovementData:
	step_down
	step_down
	step_end

RuinsOfAlphResearchCenterScientist1Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .GotAllUnown
	checkflag ENGINE_UNOWN_DEX
	iftruefwd .GotUnownDex
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftruefwd .UnownAppeared
	jumpthisopenedtext

	text "Las ruinas datan"
	line "de hace unos"
	cont "1500 años."

	para "Nadie sabe por qué"
	line "ni quién las"
	cont "construyó."
	done

.UnownAppeared:
	jumpthisopenedtext

	text "¿Han aparecido"
	line "#mon en las"
	cont "ruinas?"

	para "¡Es una noticia"
	line "increíble!"

	para "¡Habrá que ir a"
	line "investigarlo!"
	done

.GotUnownDex:
	jumpthisopenedtext

	text "¿Cuántas clases"
	line "de #mon habrá"
	cont "en las ruinas?"
	done

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotAllUnown
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

RuinsOfAlphResearchCenterScientist2Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifgreater 3, .GotAllUnown
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftruefwd .UnownAppeared
	jumpthisopenedtext

	text "Hay unos dibujos"
	line "muy raros en los"
	cont "muros de aquí."

	para "Deben de ser la"
	line "clave para aclarar"
	cont "todo este enigma."
	done

.UnownAppeared:
	jumpthisopenedtext

	text "¿Esos extraños"
	line "#mon que viste"
	cont "en las ruinas?"

	para "¡Son idénticos a"
	line "los grabados de"
	cont "las paredes!"

	para "Mmm… Eso indica"
	line "que debe de haber"
	cont "muchos tipos…"
	done

.GotAllUnown:
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .ResearchComplete
	readvar VAR_UNOWNCOUNT
	ifgreater 10, .ResearchOngoing
	jumpthisopenedtext

	text "¿Por qué habrán"
	line "aparecido ahora"
	cont "esos antiguos"
	cont "grabados murales?"

	para "El misterio se"
	line "vuelve más oscuro…"
	done

.ResearchComplete:
	writetext RuinsOfAlphResearchCenterScientist2Text_RadioWaves
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

.ResearchOngoing:
	jumpthisopenedtext

	text "Creemos que algo"
	line "hizo aparecer los"

	para "dibujos crípticos"
	line "en las ruinas."

	para "Hemos centrado"
	line "nuestros estudios"
	cont "en ello."
	done

RuinsOfAlphResearchCenterScientist4Script:
	checkevent EVENT_RUINS_OF_ALPH_CLIMAX_DONE
	iftruefwd .CanResurrectFossils
	checkflag ENGINE_UNOWN_DEX
	iffalse_jumptextfaceplayer .TooBusyText
	jumpthistextfaceplayer

	text "¿Tú también"
	line "investigas a los"
	cont "Unown?"

	para "Quizás, con tu"
	line "ayuda, tenga por"
	cont "fin tiempo"

	para "para acabar mi"
	line "estudio sobre los"
	cont "fósiles #mon"
	cont "de la zona."
	done

.CanResurrectFossils
	faceplayer
	opentext
	checkevent EVENT_CAN_RESURRECT_FOSSILS_IN_RUINS_OF_ALPH
	iftruefwd .SkipIntro
	writetext .IntroText
	waitbutton
	setevent EVENT_CAN_RESURRECT_FOSSILS_IN_RUINS_OF_ALPH
.SkipIntro
	writetext .QuestionText
	waitbutton
	loadmem wResurrectFossilScriptBank, BANK(.FaceUp)
	loadmem wResurrectFossilScript+0, LOW(.FaceUp)
	loadmem wResurrectFossilScript+1, HIGH(.FaceUp)
	farsjump AskResurrectFossilScript

.FaceUp:
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, UP
	end

.TooBusyText:
	text "A veces"
	line "encontramos"
	cont "fósiles en las"
	cont "rocas que"
	cont "excavamos aquí."

	para "Tengo muchas ganas"
	line "de estudiarlos…"

	para "pero, por ahora,"
	line "descifrar las"
	cont "ruinas me deja"
	cont "sin tiempo."
	done

.IntroText:
	text "¡Tú resolviste los"
	line "secretos de los"
	cont "Unown!"

	para "Gracias a ti, he"
	line "tenido tiempo para"
	cont "mi gran pasión:"
	cont "¡los fósiles!"

	para "¡He descubierto"
	line "cómo devolver la"
	cont "vida a los #mon"
	cont "fosilizados!"
	done

.QuestionText:
	text "Si encuentras un"
	line "fósil en alguna"
	cont "roca, tráemelo y"
	cont "lo reviviré."
	done

MapRuinsofAlphResearchCenterSignpost1Script:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iffalsefwd .SkipChecking
	checkevent EVENT_DECO_UNOWN_DOLL
	iftruefwd .SkipChecking
	jumpthisopenedtext

	text "Ruinas Alfa"

	para "Exploración"
	line "Año 10"
	done

.SkipChecking:
	readvar VAR_UNOWNCOUNT
	jumpopenedtext RuinsOfAlphResearchCenterComputerText_GotAllUnown

RuinsOfAlphResearchCenterApproachesComputerMovement:
	step_up
	step_up
	step_left
	turn_head_up
	step_end

RuinsOfAlphResearchCenterModifiedDexText:
	text "¡Listo!"

	para "He modificado tu"
	line "#dex."

	para "Le añadí un modo"
	line "opcional para"
	cont "guardar los datos"
	cont "de los Unown."

	para "Los registrará en"
	line "orden alfabético."
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "¡La #dex de"
	line "<PLAYER> se ha"
	cont "actualizado!"
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "Los Unown que"
	line "atrapes quedarán"
	cont "registrados."

	para "Comprueba cuántas"
	line "formas existen."

	para "Nos haces un gran"
	line "favor, así que te"
	cont "premiaré si das"
	cont "con todos."
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "¿Has atrapado ya a"
	line "todas las formas"
	cont "de los Unown?"

	para "¡Es un logro"
	line "fantástico!"

	para "Nos has ayudado"
	line "mucho en nuestro"
	cont "estudio."

	para "Déjame darte esto."
	done

GotUnownDollText:
	text "¡<PLAYER> recibió"
	line "el Muñeco Unown!"
	done

UnownDollSentText:
	text "¡El Muñeco Unown"
	line "se envió a casa!"
	done

RuinsofAlphResearchCenterScientistRewardText:
	text "¡Ese muñeco lo he"
	line "diseñado yo mismo!"
	done

RuinsofAlphResearchCenterScientistInterruptedText:
	text "Puedes…"
	done

RuinsofAlphResearchCenterScientistShockedText:
	text "¡¿Qué fue eso?!"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "Gracias a tu gran"
	line "ayuda avanzamos en"
	cont "nuestra labor."

	para "Parece que las"
	line "ruinas se crearon"
	cont "como hábitat para"
	cont "los #mon."
	done

RuinsOfAlphResearchCenterScientist2Text_RadioWaves:
	text "Según mis estudios"
	line "recientes…"

	para "Los dibujos raros"
	line "aparecieron al"
	cont "abrir el Centro"
	cont "#Com."

	para "¡Las ondas de"
	line "radio deben de"
	cont "guardar relación!"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "#mon misterioso"
	line "Nombre: Unown"

	para "Un total de "
	text_decimal hScriptVar, 1, 2
	line "formas"
	cont "encontradas."
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "Es una impresora."
	line "En pantalla pone:"
	cont "“PC LOAD LETTER”."

	para "… ¿Qué querrá"
	line "decir eso?"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "Es una foto del"
	line "fundador de este"
	cont "Centro: el Prof."
	cont "Silktree."
	done

RuinsOfAlphResearchCenterFossilComputerText:
	text "“Resucitando el"
	line "pasado”…"

	para "Es un artículo"
	line "sobre los fósiles"
	cont "#mon."
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "Hay muchos libros"
	line "académicos."

	para "Ruinas Antiguas…"
	line "Misterios de los"
	cont "Antiguos…"
	done
