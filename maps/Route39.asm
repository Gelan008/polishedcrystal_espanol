Route39_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, Route39SetUpPaletteSwap

	def_warp_events
	warp_event  2, 19, ROUTE_39_BARN, 1
	warp_event  7, 19, ROUTE_39_FARMHOUSE, 1
	warp_event  9,  5, ROUTE_39_RUGGED_ROAD_GATE, 3
	warp_event  3, 19, ROUTE_39_BARN, 2

	def_coord_events

	def_bg_events
	bg_event  5, 47, BGEVENT_JUMPTEXT, Route39TrainerTipsText
	bg_event  8, 21, BGEVENT_JUMPTEXT, MoomooFarmSignText
	bg_event 11,  7, BGEVENT_JUMPTEXT, RuggedRoadAheadSignText
	bg_event 15, 25, BGEVENT_JUMPTEXT, Route39SignText
	bg_event  8,  9, BGEVENT_JUMPTEXT, Route39AdvancedTips1Text
	bg_event 14, 31, BGEVENT_JUMPTEXT, Route39AdvancedTips2Text
	bg_event  5, 29, BGEVENT_ITEM + NUGGET, EVENT_ROUTE_39_HIDDEN_NUGGET

	def_object_events
	object_event  7, 30, SPRITE_COWGIRL, SPRITEMOVEDATA_WANDER, 1, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, Route39CowgirlAnnieScript, -1
	object_event 13, 45, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerSailorEugene, -1
	object_event 10, 38, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerPokefanmDerek1, -1
	object_event 11, 35, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerPokefanfRuth, -1
	pokemon_event  3, 28, MILTANK, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PINK, Route39MiltankText, -1
	pokemon_event  6, 27, MILTANK, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_WHITE_PINK, Route39MiltankText, -1
	pokemon_event  4, 31, MILTANK, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_WHITE_AZURE, Route39MiltankText, -1
	pokemon_event  8, 29, MILTANK, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PINK, Route39MiltankText, -1
	object_event 13, 23, SPRITE_PSYCHIC, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerPsychicNorman, -1
	fruittree_event  9, 26, FRUITTREE_ROUTE_39, CHESTO_BERRY, PAL_NPC_PURPLE
	object_event  4, 38, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_DARK_PURPLE, OBJECTTYPE_SCRIPT, 0, TrainerPokefanfJaime, -1
	object_event  4, 46, SPRITE_BEAUTY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route39BeautyText, -1
	object_event 15, 12, SPRITE_HIKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route39HikerText, -1
	object_event 25, 25, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBeautyOlivia, -1
	tmhmball_event  1, 23, TM_BULLDOZE, EVENT_ROUTE_39_TM_BULLDOZE
	smashrock_event 12, 10
	smashrock_event 15,  8

	object_const_def
	const ROUTE39_COWGIRL

Route39SetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 0, 34, PAL_BG_WATER, OlivineCityFlagPalettes, Route39BarnRoofRoofPalettes
	db -1 ; end

TrainerPokefanmDerek1:
	trainer POKEFANM, DEREK1, EVENT_BEAT_POKEFANM_DEREK, PokefanmDerek1SeenText, PokefanmDerek1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_POKEFANM_DEREK
	opentext
	checkflag ENGINE_DEREK_HAS_NUGGET
	iftruefwd .HasNugget
	checkcellnum PHONE_POKEFANM_DEREK
	iftruefwd .NumberAccepted
	checkpoke PIKACHU
	iffalsefwd .WantsPikachu
	checkevent EVENT_DEREK_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext PokefanMDerekText_NotBragging
	promptbutton
	setevent EVENT_DEREK_ASKED_FOR_PHONE_NUMBER
	scall .AskNumber1
	sjumpfwd .AskForNumber

.AskedAlready:
	scall .AskNumber2
.AskForNumber:
	askforphonenumber PHONE_POKEFANM_DEREK
	ifequalfwd $1, .PhoneFull
	ifequalfwd $2, .NumberDeclined
	gettrainername POKEFANM, DEREK1, STRING_BUFFER_3
	scall .RegisteredNumber
	sjumpfwd .NumberAccepted

.HasNugget:
	scall .Gift
	verbosegiveitem NUGGET, iffalsefwd .NoRoom
	clearflag ENGINE_DEREK_HAS_NUGGET
	sjumpfwd .NumberAccepted

.NoRoom:
	sjumpfwd .PackFull

.WantsPikachu:
	jumpthisopenedtext

	text "¡Pikachu es el"
	line "mejor! ¿A que sí?"
	done

.AskNumber1:
	jumpstd asknumber1m

.AskNumber2:
	jumpstd asknumber2m

.RegisteredNumber:
	jumpstd registerednumberm

.NumberAccepted:
	jumpstd numberacceptedm

.NumberDeclined:
	jumpstd numberdeclinedm

.PhoneFull:
	jumpstd phonefullm

.Gift:
	jumpstd giftm

.PackFull:
	jumpstd packfullm

GenericTrainerPokefanfRuth:
	generictrainer POKEFANF, RUTH, EVENT_BEAT_POKEFANF_RUTH, PokefanfRuthSeenText, PokefanfRuthBeatenText

	text "¿Conoces a los"
	line "#mon bebé?"
	cont "¡Son adorables!"
	done

Route39CowgirlAnnieScript:
	checkevent EVENT_GOT_PP_MAX_FROM_ROUTE_39_LEADER
	iftrue_jumptextfaceplayer .AfterText2
	faceplayer
	checkevent EVENT_BEAT_COWGIRL_ANNIE
	iftruefwd .Beaten
	checkevent EVENT_BEAT_BIRD_KEEPER_TOBY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SAILOR_HARRY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_LASS_DANA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SCHOOLBOY_CHAD
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BEAUTY_VALENCIA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BEAUTY_OLIVIA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANM_DEREK
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANF_RUTH
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SAILOR_EUGENE
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_PSYCHIC_NORMAN
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANF_JAIME
	iffalse_jumptext .IntroText
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE39_COWGIRL
	loadtrainer COWGIRL, ANNIE
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_COWGIRL_ANNIE
.Beaten:
	opentext
	writetext .AfterText1
	promptbutton
	verbosegiveitem PP_MAX, iffalse_endtext
	setevent EVENT_GOT_PP_MAX_FROM_ROUTE_39_LEADER
	jumpthisopenedtext

.AfterText2:
	text "Hacemos queso y"
	line "yogur con la leche"
	cont "de Miltank."
	done

.IntroText:
	text "¡Eh! ¡No asustes a"
	line "las Miltank!"

	para "… ¿Quieres luchar?"
	line "Estoy con la faena"
	cont "del campo…"

	para "Hagamos un trato:"
	line "vence a los demás"
	cont "entre Iris y Olivo"
	cont "y lucharé contigo."

	para "Puede que algunos"
	line "solo luchen si es"
	cont "de noche."
	done

.QuestionText:
	text "Terminé mis tareas"
	line "y tú despejaste"
	cont "estas rutas."

	para "Mi equipo venció a"
	line "Morti, ¡y podemos"
	cont "ganarte también!"

	para "¿Qué me dices?"
	done

.RefusedText:
	text "Vaya. Pues vuelvo"
	line "a cuidar de las"
	cont "Miltank."
	done

.SeenText:
	text "¡Te enseñaré de lo"
	line "que es capaz una"
	cont "vaquera!"
	done

.BeatenText:
	text "He derramado algo"
	line "de leche…"
	done

.AfterText1:
	text "¡Vaya descanso"
	line "tan intenso!"

	para "Gracias por este"
	line "rato, camarada."

	para "¡Lleva esto como"
	line "recuerdo!"
	done

GenericTrainerSailorEugene:
	generictrainer SAILOR, EUGENE, EVENT_BEAT_SAILOR_EUGENE, SailorEugeneSeenText, SailorEugeneBeatenText

	text "Atrapé y crie a"
	line "mis #mon en el"
	cont "extranjero."

	para "Me acompañan en"
	line "mis largos viajes."
	done

GenericTrainerPsychicNorman:
	generictrainer PSYCHIC_T, NORMAN, EVENT_BEAT_PSYCHIC_NORMAN, PsychicNormanSeenText, PsychicNormanBeatenText

	text "¿Sabes que cada"
	line "#mon tiene"
	cont "habilidades"
	cont "distintas?"

	para "Las personas"
	line "también. Cada una"
	cont "tiene su"
	cont "potencial."
	done

TrainerPokefanfJaime:
	faceplayer
	opentext
	checktime 1 << NITE
	iffalsefwd .NotNight
	checkevent EVENT_BEAT_POKEFANF_JAIME
	iftruefwd .Beaten
	writetext PokefanfJaimeSeenText
	waitbutton
	closetext
	winlosstext PokefanfJaimeBeatenText, 0
	loadtrainerwithpal POKEFANF, JAIME, TRAINERPAL_DARK_POKEFANF
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_POKEFANF_JAIME
	endtext

.Beaten:
	jumpthisopenedtext

	text "Conocí a mi Meowth"
	line "de noche, aquí"
	cont "mismo, en Ruta 39."

	para "No sé por qué,"
	line "pero le encanta"
	cont "entrenar aquí."

	para "Se vuelve más"
	line "cariñoso que en"
	cont "cualquier sitio."
	done

.NotNight:
	jumpthisopenedtext

	text "Je, je, je… Espero"
	line "que anochezca"
	cont "pronto."
	done

Route39MiltankText:
	text "Miltank: ¡Muuu!"
	done

SailorEugeneSeenText:
	text "Acabo de volver a"
	line "Ciudad Olivo."

	para "¿Un combate?"
	done

SailorEugeneBeatenText:
	text "¡Aaaargh!"
	done

PokefanmDerek1SeenText:
	text "¡Es el momento de"
	line "presumir de mi"
	cont "Pikachu!"
	done

PokefanmDerek1BeatenText:
	text "No me dio tiempo"
	line "a fardar de mi"
	cont "Pikachu…"
	done

PokefanMDerekText_NotBragging:
	text "¡No voy a oír tus"
	line "fanfarronadas!"

	para "¡Los Pokéfan jamás"
	line "escuchamos a otros"
	cont "presumir!"
	done

PokefanfRuthSeenText:
	text "Qué #mon tan"
	line "adorables."

	para "¡Mostremos"
	line "nuestros #mon"
	cont "a la vez!"
	done

PokefanfRuthBeatenText:
	text "No me importa"
	line "perder."
	done


PsychicNormanSeenText:
	text "Veamos de qué son"
	line "capaces tus"
	cont "#mon."
	done

PsychicNormanBeatenText:
	text "¡Oh! Tus #mon"
	line "tienen potencial."
	done


PokefanfJaimeSeenText:
	text "Llegas justo a"
	line "tiempo."

	para "¡Combatamos!"
	done

PokefanfJaimeBeatenText:
	text "Vaya, qué gran"
	line "decepción…"
	done


Route39BeautyText:
	text "¿Cuál es más alta:"
	line "la Torre Hojalata"
	cont "de Ciudad Iris,"

	para "o el Faro de"
	line "Ciudad Olivo?"

	para "¡La Torre Hojalata"
	line "sin duda alguna!"
	done

Route39HikerText:
	text "¡Al norte de Olivo"
	line "está la frontera"
	cont "de Johto!"

	para "Una ruta dura por"
	line "terreno escarpado,"
	cont "y luego una"
	cont "montaña helada…"

	para "Dicen que algunos"
	line "#mon se adaptan"
	cont "para sobrevivir."

	para "… Pero sin unas"
	line "Gafas Aislantes"
	cont "de seguridad,"

	para "no puedo iniciar"
	line "la marcha…"
	done

Route39SignText:
	text "Ruta 39"

	para "Ciudad Olivo -"
	line "Ciudad Iris"
	done

Route39AdvancedTips1Text:
	text "¡Consejo Avanzado!"

	para "¡La Tormenta Arena"
	line "sube la Def. Esp."
	cont "al tipo Roca!"

	para "¡Y el Granizo sube"
	line "la Defensa al tipo"
	cont "Hielo!"
	done

Route39AdvancedTips2Text:
	text "¡Consejo Avanzado!"

	para "¡Un #mon con"
	line "Ojo Compuesto o"
	cont "Moneda Amuleto"
	cont "equipada"

	para "ayudará a"
	line "encontrar #mon"
	cont "salvajes"
	cont "con objetos!"
	done

RuggedRoadAheadSignText:
	text "Camino Pedregoso"
	line "más adelante"

	para "Al norte"
	line "Cumbre Nevada"
	done

MoomooFarmSignText:
	text "Granja Mu-mu"

	para "Disfruta de rica"
	line "leche muy fresca"
	cont "y deliciosa."
	done

Route39TrainerTipsText:
	text "Pistas Entrenador"

	para "Usa Golpe Cabeza"
	line "en los árboles"
	cont "para hacer caer"
	cont "#mon."

	para "¡Caerán clases de"
	line "#mon distintas!"

	para "¡Usa Golpe Cabeza"
	line "en cada árbol que"
	cont "veas!"
	done
