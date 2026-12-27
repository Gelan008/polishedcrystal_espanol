Route45_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  3, DARK_CAVE_BLACKTHORN_ENTRANCE, 1
	warp_event 16, 26, HIDDEN_CAVE_GROTTO, 1

	def_coord_events

	def_bg_events
	bg_event 17,  3, BGEVENT_JUMPTEXT, Route45SignText
	bg_event  6,  4, BGEVENT_JUMPTEXT, Route45DarkCaveSignText
	bg_event 17, 82, BGEVENT_ITEM + PP_UP, EVENT_ROUTE_45_HIDDEN_PP_UP
	bg_event 16, 25, BGEVENT_JUMPSTD, cavegrotto, HIDDENGROTTO_ROUTE_45

	def_object_events
	object_event 19, 79, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, Route45Dragon_tamerScript, -1
	object_event  5, 63, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBattleGirlNozomi, -1
	object_event 12, 20, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerErik, -1
	object_event 19, 69, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHikerMichael, -1
	object_event  7, 32, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerHikerParry, -1
	object_event 13, 69, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerTimothy, -1
	object_event 16, 54, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBlackbeltKenji, -1
	object_event 21, 22, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainermRyan, -1
	object_event  6, 37, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCooltrainerfKelly, -1
	fruittree_event 20, 84, FRUITTREE_ROUTE_45, LEPPA_BERRY, PAL_NPC_RED
	itemball_event  8, 55, NUGGET, 1, EVENT_ROUTE_45_NUGGET
	itemball_event  5, 70, REVIVE, 1, EVENT_ROUTE_45_REVIVE
	itemball_event  7, 24, ELIXIR, 1, EVENT_ROUTE_45_ELIXIR
	itemball_event 15, 36, MAX_POTION, 1, EVENT_ROUTE_45_MAX_POTION
	object_event  4, 74, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperQuentin, -1
	object_event -5, 91, SPRITE_HIKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

	object_const_def
	const ROUTE45_DRAGON_TAMER

Route45Dragon_tamerScript:
	checkevent EVENT_GOT_FOCUS_SASH_FROM_ROUTE_45_LEADER
	iftrue_jumptextfaceplayer .AfterText2
	faceplayer
	checkevent EVENT_BEAT_DRAGON_TAMER_AEGON
	iftruefwd .Beaten
	checkevent EVENT_BEAT_BATTLE_GIRL_NOZOMI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BLACKBELT_KENJI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_ERIK
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_MICHAEL
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_PARRY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_TIMOTHY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERM_RYAN
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERF_KELLY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_CAMPER_QUENTIN
	iffalse_jumptext .IntroText
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE45_DRAGON_TAMER
	loadtrainer DRAGON_TAMER, AEGON
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_DRAGON_TAMER_AEGON
.Beaten:
	opentext
	writetext .AfterText1
	promptbutton
	verbosegiveitem FOCUS_SASH, iffalse_endtext
	setevent EVENT_GOT_FOCUS_SASH_FROM_ROUTE_45_LEADER
	jumpthisopenedtext

.AfterText2:
	text "Criar #mon de"
	line "tipo Dragón es"
	cont "maravilloso."

	para "¡Deberías hacerte"
	line "Domadragón!"
	done

.IntroText:
	text "Entreno aquí a"
	line "mis dragones."

	para "¿Un combate? ¡Solo"
	line "si es de verdad!"

	para "Demuestra tu valía"
	line "venciendo a todos"
	cont "en esta ruta y"
	cont "lucharé contigo."
	done

.QuestionText:
	text "¡Ah, has vencido a"
	line "todos! Es hora de"
	cont "un duelo: tus"
	cont "#mon contra mis"
	cont "dragones."

	para "¿Empezamos ya?"
	done

.RefusedText:
	text "Sin problema."
	line "Seguiré con mi"
	cont "entrenamiento."
	done

.SeenText:
	text "¡A ver si aguantas"
	line "el gran poder de"
	cont "mis dragones!"

	para "¡Adelante,"
	line "Dragonite!"
	done

.BeatenText:
	text "¡Qué gran poder!"
	line "¡Mis #mon no"
	cont "han sido rivales"
	cont "para ti!"
	done

.AfterText1:
	text "¡Tu fuerza iguala"
	line "a la mía!"

	para "Toma esto. Te lo"
	line "has merecido."
	done

GenericTrainerBattleGirlNozomi:
	generictrainer BATTLE_GIRL, NOZOMI, EVENT_BEAT_BATTLE_GIRL_NOZOMI, BattleGirlNozomiSeenText, BattleGirlNozomiBeatenText

	text "¡Gracias por este"
	line "entrenamiento,"
	cont "<PLAYER>!"
	done

TrainerBlackbeltKenji:
	trainer BLACKBELT_T, KENJI1, EVENT_BEAT_BLACKBELT_KENJI, BlackbeltKenji1SeenText, BlackbeltKenji1BeatenText, 0, BlackbeltKenji1Script

BlackbeltKenji1Script:
	loadvar VAR_CALLERID, PHONE_BLACKBELT_KENJI
	opentext
	checkcellnum PHONE_BLACKBELT_KENJI
	iftruefwd .Registered
	checkevent EVENT_KENJI_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	special Special_SampleKenjiBreakCountdown
	writetext BlackbeltKenjiAfterBattleText
	waitbutton
	setevent EVENT_KENJI_ASKED_FOR_PHONE_NUMBER
	scall Route45AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route45AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_BLACKBELT_KENJI
	ifequalfwd $1, Route45PhoneFullM
	ifequalfwd $2, Route45NumberDeclinedM
	gettrainername BLACKBELT_T, KENJI1, STRING_BUFFER_3
	scall Route45RegisteredNumberM
	sjumpfwd Route45NumberAcceptedM

.Registered:
	readvar VAR_KENJI_BREAK
	ifnotequal $1, Route45NumberAcceptedM
	checktime 1 << MORN
	iftruefwd .Morning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .Night
	checkevent EVENT_KENJI_ON_BREAK
	iffalsefwd Route45NumberAcceptedM
	scall Route45GiftM
	verbosegiveitem PP_UP, iffalsefwd .NoRoom
	clearevent EVENT_KENJI_ON_BREAK
	special Special_SampleKenjiBreakCountdown
	sjumpfwd Route45NumberAcceptedM

.Morning:
	jumpthisopenedtext

	text "Voy a entrenar un"
	line "poco más antes de"
	cont "parar a comer."
	done

.Night:
	jumpthisopenedtext

	text "Hemos descansado"
	line "mucho al comer,"

	para "¡así que tenemos"
	line "fuerzas de nuevo!"

	para "¡Vamos a volver a"
	line "entrenar!"
	done

.NoRoom:
	sjumpfwd Route45PackFullM

Route45AskNumber1M:
	jumpstd asknumber1m

Route45AskNumber2M:
	jumpstd asknumber2m

Route45RegisteredNumberM:
	jumpstd registerednumberm

Route45NumberAcceptedM:
	jumpstd numberacceptedm

Route45NumberDeclinedM:
	jumpstd numberdeclinedm

Route45PhoneFullM:
	jumpstd phonefullm

Route45RematchM:
	jumpstd rematchm

Route45GiftM:
	jumpstd giftm

Route45PackFullM:
	jumpstd packfullm

HikerParryHasIron:
	setevent EVENT_PARRY_IRON
	jumpstd packfullm
	end

Route45RematchGiftM:
	jumpstd rematchgiftm

GenericTrainerHikerErik:
	generictrainer HIKER, ERIK, EVENT_BEAT_HIKER_ERIK, HikerErikSeenText, HikerErikBeatenText

	text "Volveré a la Ruta"
	line "Helada de Endrino"

	para "a entrenar un poco"
	line "más."
	done

GenericTrainerHikerMichael:
	generictrainer HIKER, MICHAEL, EVENT_BEAT_HIKER_MICHAEL, HikerMichaelSeenText, HikerMichaelBeatenText

	text "¡Madre mía, cómo"
	line "me gusta Más PS!"
	cont "¡Mmm, qué rico!"

	para "¡Me bebo todo el"
	line "de mis #mon!"

	para "¡Es que no puedo"
	line "evitarlo!"
	done

TrainerHikerParry:
	trainer HIKER, PARRY1, EVENT_BEAT_HIKER_PARRY, HikerParry1SeenText, HikerParry1BeatenText, 0, HikerParry1Script

HikerParry1Script:
	loadvar VAR_CALLERID, PHONE_HIKER_PARRY
	opentext
	checkflag ENGINE_PARRY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkcellnum PHONE_HIKER_PARRY
	iftrue Route45NumberAcceptedM
	checkevent EVENT_PARRY_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext HikerParryAfterBattleText
	promptbutton
	setevent EVENT_PARRY_ASKED_FOR_PHONE_NUMBER
	scall Route45AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route45AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_HIKER_PARRY
	ifequal $1, Route45PhoneFullM
	ifequal $2, Route45NumberDeclinedM
	gettrainername HIKER, PARRY1, STRING_BUFFER_3
	scall Route45RegisteredNumberM
	sjump Route45NumberAcceptedM

.WantsBattle:
	scall Route45RematchM
	winlosstext HikerParry1BeatenText, 0
	readmem wParryFightCount
	ifequalfwd 2, .Fight2
	ifequalfwd 1, .Fight1
	ifequalfwd 0, .LoadFight0
.Fight2:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .LoadFight2
.Fight1:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .LoadFight1
.LoadFight0:
	loadtrainer HIKER, PARRY1
	startbattle
	reloadmapafterbattle
	loadmem wParryFightCount, 1
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer HIKER, PARRY2
	startbattle
	reloadmapafterbattle
	loadmem wParryFightCount, 2
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer HIKER, PARRY3
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	checkevent EVENT_PARRY_IRON
	iftruefwd .HasIron
	checkevent EVENT_GOT_IRON_FROM_PARRY
	iftruefwd .GotIron
	scall Route45RematchGiftM
	verbosegiveitem IRON, iffalse HikerParryHasIron
	setevent EVENT_GOT_IRON_FROM_PARRY
	sjump Route45NumberAcceptedM

.GotIron:
	end

.HasIron:
	opentext
	writetext HikerParryGivesIronText
	waitbutton
	verbosegiveitem IRON, iffalse HikerParryHasIron
	clearevent EVENT_PARRY_IRON
	setevent EVENT_GOT_IRON_FROM_PARRY
	sjump Route45NumberAcceptedM

GenericTrainerHikerTimothy:
	generictrainer HIKER, TIMOTHY, EVENT_BEAT_HIKER_TIMOTHY, HikerTimothySeenText, HikerTimothyBeatenText

	text "Lo mejor que me ha"
	line "pasado en la vida"

	para "ha sido descubrir"
	line "a los #mon."
	done

GenericTrainerCooltrainermRyan:
	generictrainer COOLTRAINERM, RYAN, EVENT_BEAT_COOLTRAINERM_RYAN, CooltrainermRyanSeenText, CooltrainermRyanBeatenText

	text "Veo que crías a"
	line "tus #mon con"
	cont "mucho esmero."

	para "Ese gran vínculo"
	line "te salvará en"
	cont "apuros difíciles."
	done

GenericTrainerCooltrainerfKelly:
	generictrainer COOLTRAINERF, KELLY, EVENT_BEAT_COOLTRAINERF_KELLY, CooltrainerfKellySeenText, CooltrainerfKellyBeatenText

	text "No soy partidaria"
	line "de usar ataques"
	cont "demasiado fuertes."

	para "Quiero ganar, pero"
	line "tampoco quiero"
	cont "dañar a los"
	cont "#mon."
	done

GenericTrainerCamperQuentin:
	generictrainer CAMPER, QUENTIN, EVENT_BEAT_CAMPER_QUENTIN, CamperQuentinSeenText, CamperQuentinBeatenText

	text "¿Has estado en la"
	line "Torre Batalla?"

	para "Allí nunca, jamás"
	line "pierdo, pero…"
	done

BattleGirlNozomiSeenText:
	text "¡Aquí no caben los"
	line "#mon débiles!"
	done

BattleGirlNozomiBeatenText:
	text "¡Vaya combate!"
	done

HikerErikSeenText:
	text "¡Hay que estar"
	line "preparado para"
	cont "todo!"

	para "¡Veamos si has"
	line "criado bien a tus"
	cont "#mon!"
	done

HikerErikBeatenText:
	text "¡Oh, he perdido!"
	done

HikerMichaelSeenText:
	text "¡Epa! ¡Tienes"
	line "muchas agallas!"

	para "¡Pero en agallas"
	line "el amo soy yo!"
	done

HikerMichaelBeatenText:
	text "¡A mis #mon les"
	line "faltaban agallas!"
	done

HikerParry1SeenText:
	text "¡Mis #mon están"
	line "llenos de fuerza!"
	done

HikerParry1BeatenText:
	text "¡Ja, ja, ja!"
	line "¡Menuda paliza me"
	cont "has dado!"
	done

HikerParryAfterBattleText:
	text "No se me da bien"
	line "pensar, ¿sabes?"

	para "¡Así que solo tiro"
	line "hacia adelante con"
	cont "fuerza bruta!"
	done

HikerTimothySeenText:
	text "¿Por qué escalo"
	line "montañas?"

	para "Porque están ahí."

	para "¿Por qué entreno a"
	line "#mon?"

	para "¡Porque están ahí!"
	done

HikerTimothyBeatenText:
	text "Derrotas…"
	line "¡También las hay!"
	done

HikerParryGivesIronText:
	text "¡No encuentro la"
	line "forma de ganar!"
	cont "¡Sigue así!"

	para "Ah, toma esto:"
	line "el regalo que no"
	cont "te pudiste llevar."
	done

BlackbeltKenji1SeenText:
	text "Estaba entrenando"
	line "aquí a solas."

	para "¡He aquí el fruto"
	line "de mi esfuerzo!"
	done

BlackbeltKenji1BeatenText:
	text "¡Uaaaarrrg!"
	done

BlackbeltKenjiAfterBattleText:
	text "Esto pide medidas"
	line "extremas."

	para "Debo internarme"
	line "en los montes a"
	cont "entrenar a solas."
	done

CooltrainermRyanSeenText:
	text "¿Qué opinas tú de"
	line "la crianza de los"
	cont "#mon?"
	done

CooltrainermRyanBeatenText:
	text "Te has ganado mi"
	line "respeto."
	done

CooltrainerfKellySeenText:
	text "¿Cuál es tu plan"
	line "de combate?"

	para "Es insensato usar"
	line "ataques fuertes a"
	cont "lo loco."
	done

CooltrainerfKellyBeatenText:
	text "Está bien. ¡He"
	line "perdido!"
	done

CamperQuentinSeenText:
	text "¡Soy muy, pero que"
	line "muy fuerte!"

	para "¿Hay algún sitio"
	line "donde demostrar lo"
	cont "fuerte que soy?"
	done

CamperQuentinBeatenText:
	text "¡En la Torre"
	line "Batalla yo era"
	cont "fuerte…!"
	done

Route45SignText:
	text "Ruta 45"
	line "Camino de montaña"
	cont "más adelante"
	done

Route45DarkCaveSignText:
	text "Cueva Oscura"
	done
