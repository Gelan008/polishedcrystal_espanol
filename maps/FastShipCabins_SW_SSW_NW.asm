FastShipCabins_SW_SSW_NW_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  0, FAST_SHIP_1F, 5
	warp_event  2, 19, FAST_SHIP_1F, 6
	warp_event  3, 19, FAST_SHIP_1F, 6
	warp_event  2, 31, FAST_SHIP_1F, 7
	warp_event  3, 31, FAST_SHIP_1F, 7

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_READ, FastShipBed
	bg_event  7,  2, BGEVENT_READ, FastShipBed

	def_object_events
	object_event  1, 15, SPRITE_FIREBREATHER, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFirebreatherLyle, EVENT_FAST_SHIP_PASSENGERS_FIRST_TRIP
	object_event  6, 15, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBug_catcherKen, EVENT_FAST_SHIP_PASSENGERS_WESTBOUND
	object_event  5, 27, SPRITE_RICH_BOY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRichBoyWinston, EVENT_FAST_SHIP_PASSENGERS_FIRST_TRIP
	object_event  1, 26, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBeautyCassie, EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	object_event  3, 28, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGuitaristmClyde, EVENT_FAST_SHIP_PASSENGERS_WESTBOUND

GenericTrainerFirebreatherLyle:
	generictrainer FIREBREATHER, LYLE, EVENT_BEAT_FIREBREATHER_LYLE, FirebreatherLyleSeenText, FirebreatherLyleBeatenText

	text "Supongo que el"
	line "fuego es débil en"
	cont "el mar."

	para "¿No importa?"
	line "¿De verdad?"
	done

GenericTrainerBug_catcherKen:
	generictrainer BUG_CATCHER, KEN, EVENT_BEAT_BUG_CATCHER_KEN, Bug_catcherKenSeenText, Bug_catcherKenBeatenText

	text "¡Puedes encontrar"
	line "muchos #mon en"
	cont "los árboles de"
	cont "Johto!"
	done

GenericTrainerRichBoyWinston:
	generictrainer RICH_BOY, WINSTON, EVENT_BEAT_RICH_BOY_WINSTON, RichBoyWinstonSeenText, RichBoyWinstonBeatenText

	text "Este barco es tan"
	line "aburrido."
	done

GenericTrainerBeautyCassie:
	generictrainer BEAUTY, CASSIE, EVENT_BEAT_BEAUTY_CASSIE, BeautyCassieSeenText, BeautyCassieBeatenText

	text "Viajar es lo mejor"
	line "para curar un mal"
	cont "de amores."

	para "Pero el S.S. Aqua"
	line "va tan rápido que"
	cont "no da tiempo a"
	cont "olvidar."
	done

TrainerGuitaristmClyde:
	trainer GUITARISTM, CLYDE, EVENT_BEAT_GUITARISTM_CLYDE, GuitaristmClydeSeenText, GuitaristmClydeBeatenText, 0, GuitaristmClydeScript

GuitaristmClydeScript:
	endifjustbattled
	opentext
	checkbp 0
	iffalsefwd .BattleTower
	jumpthisopenedtext

	text "Hablando de la"
	line "Torre Radio,"

	para "¿cuál es el número"
	line "premiado de hoy?"
	done

.BattleTower:
	jumpthisopenedtext

	text "Iba a debutar en"
	line "la Torre Batalla…"

	para "Debería volver a"
	line "Carmín y volver a"
	cont "entrenar."
	done

FastShipBed:
	showtext FastShipBedText1
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	special HealParty
	playmusic MUSIC_HEAL
	pause 60
	turnobject PLAYER, LEFT
	special RestartMapMusic
	special Special_FadeInQuickly
	showtext FastShipBedText2
	checkevent EVENT_FAST_SHIP_HAS_ARRIVED
	iftruefwd .AlreadyArrived
	checkevent EVENT_FAST_SHIP_FOUND_GIRL
	iftruefwd .CanArrive
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iftruefwd .CanArrive
.AlreadyArrived:
	end

.CanArrive:
	playsound SFX_ELEVATOR_END
	pause 30
	checkevent EVENT_FAST_SHIP_DESTINATION_OLIVINE
	iftruefwd .ArrivedOlivine
	showtext FastShipArrivedVermilionText
	setevent EVENT_FAST_SHIP_HAS_ARRIVED
	end

.ArrivedOlivine:
	showtext FastShipArrivedOlivineText
	setevent EVENT_FAST_SHIP_HAS_ARRIVED
	end

FirebreatherLyleSeenText:
	text "¡Voy a Kanto a"
	line "hacer mis shows"
	cont "escupefuego!"
	done

FirebreatherLyleBeatenText:
	text "Puf… La llama"
	line "es enana…"
	done

Bug_catcherKenSeenText:
	text "¡Voy a visitar a"
	line "mi abuela para"
	cont "atrapar bichos!"
	done

Bug_catcherKenBeatenText:
	text "Oh, guau."
	line "¡Eres duro!"
	done

RichBoyWinstonSeenText:
	text "¡Es imposible que"
	line "puedas pagarte un"
	cont "ticket!"

	para "¡Aquí tenemos a un"
	line "polizón!"
	done

RichBoyWinstonBeatenText:
	text "¡Guau! ¿A quién le"
	line "compraste tus"
	cont "#mon tan"
	cont "buenos?"
	done

BeautyCassieSeenText:
	text "Intento olvidar"
	line "mis penas."
	cont "¡A luchar!"
	done

BeautyCassieBeatenText:
	text "Mi corazón llora…"
	done

GuitaristmClydeSeenText:
	text "Voy a hacer una"
	line "audición de mis"
	cont "canciones en la"
	cont "Torre Radio de"
	cont "Ciudad Trigal."
	done

GuitaristmClydeBeatenText:
	text "¡Guau!"
	line "¡Distorsión total!"
	done



FastShipBedText1:
	text "¡Una cama cómoda!"
	line "Hora de dormir…"
	done

FastShipBedText2:
	text "¡Ah! ¡Renovado y"
	line "restaurado!"
	done

FastShipArrivedOlivineText:
	text "El S.S. Aqua ha"
	line "llegado a C."
	cont "Olivo."
	done

FastShipArrivedVermilionText:
	text "El S.S. Aqua ha"
	line "llegado a Ciudad"
	cont "Carmín."
	done
