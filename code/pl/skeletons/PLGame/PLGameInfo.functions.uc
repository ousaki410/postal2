// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.PLGameInfo.AddController

function AddController()
	{
		local @NULL newcat;

		// End:0x9E
		if(__NFUN_130__(__NFUN_114__(newcat.Controller, none), __NFUN_151__(newcat.Health, 0)))
		{
			// End:0x5E
			if(__NFUN_119__(newcat.ControllerClass, none))
			{
				newcat.Controller = __NFUN_278__(newcat.ControllerClass);
			}
			// End:0x8F
			if(__NFUN_119__(newcat.Controller, none))
			{
				newcat.Controller.Possess(newcat);
			}
			newcat.CheckForAIScript();
		}
		return;
	}

// obj decompile PLGame.PLGameInfo.C4ErrandFix

function C4ErrandFix()
	{
		local int i;

		plgs = PLGameState(TheGameState);
		// End:0x1D
		if(__NFUN_114__(plgs, none))
		{
			return;
		}
		i = 0;
		J0x24:

		// End:0x98 [Loop If]
		if(__NFUN_150__(i, plgs.GameStateVariables.Length))
		{
			// End:0x8E
			if(__NFUN_130__(__NFUN_254__(plgs.GameStateVariables[i].VarName, 'C4Done'), __NFUN_180__(plgs.GameStateVariables[i].Value, float(1))))
			{
				bC4Done = true;
				// [Explicit Break]
				goto J0x98;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x24;
		}
		J0x98:

		// End:0xB6
		if(bC4Done)
		{
			// End:0xB5
			foreach __NFUN_313__(Class'PLInventory.C4Pickup', pick)
			{
				// End:0xB5
				break;				
			}			
		}
		// End:0xC9
		if(__NFUN_119__(pick, none))
		{
			bC4Done = false;
		}
		// End:0x235
		if(__NFUN_130__(bC4Done, __NFUN_129__(IsErrandCompleted("GetC4"))))
		{
			i = 0;
			J0xED:

			// End:0x235 [Loop If]
			if(__NFUN_150__(i, Days[4].Errands.Length))
			{
				// End:0x22B
				if(__NFUN_122__(Days[4].Errands[i].UniqueName, "GetC4"))
				{
					Days[4].Errands[i].ForceCompletion(TheGameState, GetPlayer());
					SaveCompletedErrand(4, i);
					// End:0x193
					if(__NFUN_154__(4, TheGameState.CurrentDay))
					{
						__NFUN_165__(TheGameState.ErrandsCompletedToday);
					}
					GetPlayer().ClientMessage("Broken game save detected - 'Get C4' errand has been marked as completed for you.");
					// End:0x228
					if(__NFUN_122__(Level.Title, "Survivalist Encampment"))
					{
						__NFUN_113__('C4BrokenState');
					}
					// [Explicit Break]
					goto J0x235;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xED;
			}
		}
		J0x235:

		return;
	}

// obj decompile PLGame.PLGameInfo.CheckCatRain

function CheckCatRain()
	{
		local float DeltaTime;

		__NFUN_185__(CatRainTime, DeltaTime);
		// End:0x53
		if(__NFUN_178__(CatRainTime, float(0)))
		{
			bRainingCats = __NFUN_129__(bRainingCats);
			// End:0x47
			if(bRainingCats)
			{
				CatRainTime = __NFUN_174__(25.0000000, float(__NFUN_167__(50)));				
			}
			else
			{
				CatRainTime = float(__NFUN_167__(25));
			}
		}
		// End:0x2C5
		if(__NFUN_130__(bRainingCats, bCurrentMapOkForCats))
		{
			__NFUN_185__(NewCatTime, DeltaTime);
			// End:0x2C5
			if(__NFUN_178__(NewCatTime, float(0)))
			{
				p2p = GetPlayer();
				// End:0x2C5
				if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.MyPawn, none)))
				{
					NewCatTime = __NFUN_174__(1.0000000, float(__NFUN_167__(6)));
					StartLoc = Vector(p2p.MyPawn.Rotation);
					StartLoc.Z = 0.0000000;
					StartLoc = __NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), float(4000)), float(200)), StartLoc);
					// End:0x164
					if(__NFUN_152__(p2p.MyPawn.Health, 0))
					{
						TempF = __NFUN_171__(0.5000000, float(__NFUN_146__(4000, 200)));
						__NFUN_184__(StartLoc.X, TempF);
						__NFUN_184__(StartLoc.Y, TempF);
					}
					TempF = __NFUN_171__(0.5000000, float(1500));
					StartLoc.X = __NFUN_174__(StartLoc.X, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1500)), TempF));
					StartLoc.Y = __NFUN_174__(StartLoc.Y, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1500)), TempF));
					__NFUN_184__(StartLoc.Z, float(3000));
					StartLoc = __NFUN_215__(StartLoc, p2p.MyPawn.Location);
					Dir = __NFUN_252__();
					Dir.Z = -1.0000000;
					// End:0x244
					if(__NFUN_176__(__NFUN_195__(), 0.1000000))
					{
						catr = __NFUN_278__(Class'PLFX.CowRocket',,, StartLoc, Rotator(Dir));						
					}
					else
					{
						catr = __NFUN_278__(Class'Inventory.CatRocket',,, StartLoc, Rotator(Dir));
					}
					// End:0x2C5
					if(__NFUN_119__(catr, none))
					{
						catr.AmbientGlow = 255;
						Dir = Vector(catr.Rotation);
						catr.Velocity = __NFUN_213__(float(100), Dir);
						catr.Acceleration.Z = -1200.0000000;
					}
				}
			}
		}
		return;
	}

// obj decompile PLGame.PLGameInfo.CheckDudeHeadskin

function CheckDudeHeadskin()
	{
		local @NULL TheDude;

		// End:0x20
		foreach __NFUN_313__(Class'PLGame.PLPostalDude', TheDude)
		{
			TheDude.DudeCheckHeadSkin();			
		}		
		return;
	}

// obj decompile PLGame.PLGameInfo.CheckForErrandCompletion

function CheckForErrandCompletion()
	{
		local @NULL Other;

		// End:0x0D
		if(__NFUN_114__(TheGameState, none))
		{
			return false;
		}
		bCompleted = Days[TheGameState.CurrentDay].CheckForErrandCompletion(Other, Another, ActionPawn, bPremature, TheGameState, Errand, CompletionTrigger, SendPlayerURL);
		// End:0x80
		if(__NFUN_130__(__NFUN_122__(SendToURL, ""), __NFUN_123__(SendPlayerURL, "")))
		{
			SendToURL = SendPlayerURL;
		}
		// End:0xDB
		if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 0), __NFUN_154__(Errand, 1)))
		{
			PLGameState(TheGameState).bWiseWangHack = true;
			Days[0].Errands[3].Goals[0] = WiseWangGoalAfterKennel;
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 0), __NFUN_154__(Errand, 3)))
		{
			PLGameState(TheGameState).bKennelHack = true;
			Days[0].Errands[1].Goals[0] = KennelGoalAfterWiseWang;
		}
		// End:0x1F9
		if(bCompleted)
		{
			__NFUN_165__(TheGameState.ErrandsCompletedToday);
			SaveCompletedErrand(TheGameState.CurrentDay, Errand);
			// End:0x17F
			if(__NFUN_114__(ThisPlayer, none))
			{
				ThisPlayer = GetPlayer();
			}
			// End:0x1D5
			if(__NFUN_129__(IsWeekend()))
			{
				// End:0x1BC
				if(__NFUN_123__(SendToURL, ""))
				{
					bCrossOutErrandDuringLoad = true;
					ErrandCompletedDuringLoad = Errand;
					SendPlayerTo(ThisPlayer, SendToURL);					
				}
				else
				{
					ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);
				}
			}
			CheckForErrandCompletion(ThisPlayer, ThisPlayer, ThisPlayer.Pawn, ThisPlayer, false);
		}
		return bCompleted;
		return;
	}

// obj decompile PLGame.PLGameInfo.CheckForSuperChamp

function CheckForSuperChamp()
	{
		local @NULL Doge;

		DudePawn = FPSPawn(GetPlayer().Pawn);
		// End:0x27
		if(__NFUN_114__(DudePawn, none))
		{
			return;
		}
		// End:0x53
		foreach __NFUN_313__(Class'People.DogPawn', Doge)
		{
			// End:0x52
			if(__NFUN_114__(Doge.Class, SuperChampClass))
			{
				// End:0x53
				break;
			}			
		}		
		// End:0xBD
		if(__NFUN_132__(__NFUN_114__(Doge, none), __NFUN_119__(Doge.Class, SuperChampClass)))
		{
			Doge = __NFUN_278__(SuperChampClass,,, DudePawn.Location, DudePawn.Rotation);
			// End:0xB2
			if(__NFUN_114__(Doge, none))
			{
				return;
			}
			AddController(Doge);
		}
		DogC = DogController(Doge.Controller);
		DogC.HookHero(DudePawn);
		DogC.ChangeHeroLove(DogC.130, 0);
		DogC.GoToHero();
		return;
	}

// obj decompile PLGame.PLGameInfo.DudeShouldBeBandaged

function DudeShouldBeBandaged()
	{
		local bool ReturnValue;

		// End:0x24
		if(__NFUN_130__(__NFUN_119__(TheGameState, none), __NFUN_150__(TheGameState.CurrentDay, 4)))
		{
			return true;
		}
		return false;
		return;
	}

// obj decompile PLGame.PLGameInfo.EndOfGame

function EndOfGame()
	{
		local @NULL Player;

		P2RootWindow(Player.Player.InteractionMaster.BaseMenu).EndingGame();
		TheGameState.TimeStop = Level.GetMillisecondsNow();
		bShowStatsDuringLoad = true;
		// End:0x83
		if(__NFUN_132__(__NFUN_179__(GetDifficultyOffset(), float(0)), TheGameState.bEGameStart))
		{
			InfoSeqTime = GetSeqTime();
		}
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle InfoSeqTime"), string(InfoSeqTime)));
		RecordEnding();
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " GameRefVal new InfoSeqTime "), string(InfoSeqTime)), " GameRefVal "), string(GameRefVal)), " fover "), string(FOver)));
		// End:0x29B
		if(__NFUN_154__(TheGameState.startday, 0))
		{
			// End:0x17F
			if(FinallyOver())
			{
				// End:0x17F
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLFridayComplete');
				}
			}
			// End:0x1EF
			if(__NFUN_130__(__NFUN_178__(TheGameState.TimeElapsed, PLGameState(TheGameState).6300.0000000), __NFUN_129__(VerifySeqTime())))
			{
				// End:0x1EF
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLSpeedRun', true);
				}
			}
			// End:0x255
			if(__NFUN_154__(__NFUN_146__(TheGameState.PeopleKilled, PLGameState(TheGameState).AnimalKills), 0))
			{
				// End:0x255
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLJesusRun', true);
				}
			}
			// End:0x29B
			if(InNightmareMode())
			{
				// End:0x29B
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLPOSTALRun', true);
				}
			}
		}
		bQuitting = true;
		SendPlayerTo(GetPlayer(), MainMenuURL, true);
		return;
	}

// obj decompile PLGame.PLGameInfo.GameInfoIsNowValid

function GameInfoIsNowValid()
	{
		local @NULL P;

		super(P2GameInfoSingle).GameInfoIsNowValid();
		// End:0x13
		if(__NFUN_129__(IsApocalypse()))
		{
			return;
		}
		// End:0x3EB
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', P)
		{
			// End:0xF2
			if(__NFUN_132__(P.__NFUN_303__('PLRWSStaff'), P.__NFUN_303__('PLRWSFollower')))
			{
				// End:0xD0
				if(IsErrandCompleted("KillVince"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0xCD
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}					
				}
				else
				{
					P.bPlayerIsEnemy = true;
					P.bPlayerIsFriend = false;
				}
			}
			// End:0x1AB
			if(P.__NFUN_303__('PLZombie'))
			{
				// End:0x189
				if(IsErrandCompleted("KillMikeJ"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x186
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}					
				}
				else
				{
					P.bPlayerIsEnemy = true;
					P.bPlayerIsFriend = false;
				}
			}
			// End:0x263
			if(P.__NFUN_303__('Farcii'))
			{
				// End:0x241
				if(IsErrandCompleted("KillZack"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x23E
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}					
				}
				else
				{
					P.bPlayerIsEnemy = true;
					P.bPlayerIsFriend = false;
				}
			}
			// End:0x31B
			if(P.__NFUN_303__('Colemen'))
			{
				// End:0x2F9
				if(IsErrandCompleted("KillGary"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x2F6
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}					
				}
				else
				{
					P.bPlayerIsEnemy = true;
					P.bPlayerIsFriend = false;
				}
			}
			// End:0x3EA
			if(__NFUN_132__(P.__NFUN_303__('PLFanatics'), P.__NFUN_303__('PLKumquat')))
			{
				// End:0x3C8
				if(IsErrandCompleted("KillOsama"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x3C5
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}
					// End:0x3EA
					continue;
				}
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}			
		}		
		return;
	}

// obj decompile PLGame.PLGameInfo.IsApocalypse

function IsApocalypse()
	{
		local bool ReturnValue;

		// End:0x17
		if(__NFUN_154__(TheGameState.CurrentDay, 6))
		{
			return true;
		}
		return false;
		return;
	}

// obj decompile PLGame.PLGameInfo.MapOkForCats

function MapOkForCats()
	{
		local string MapName;

		// End:0x1EF
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_124__(MapName, "pl-bandithideout"), __NFUN_124__(MapName, "pl-brewery")), __NFUN_124__(MapName, "pl-colemancave")), __NFUN_124__(MapName, "pl-eastmall")), __NFUN_124__(MapName, "pl-finalboss")), __NFUN_124__(MapName, "pl-hell_part1")), __NFUN_124__(MapName, "pl-hell_part2")), __NFUN_124__(MapName, "pl-library1")), __NFUN_124__(MapName, "pl-library2")), __NFUN_124__(MapName, "pl-robofact")), __NFUN_124__(MapName, "pl-saloon")), __NFUN_124__(MapName, "pl-slaughterhouse")), __NFUN_124__(MapName, "pl-torabora")), __NFUN_124__(MapName, "pl-underhub")), __NFUN_124__(MapName, "pl-westmall")), __NFUN_124__(MapName, "pl-winterwonderland")), __NFUN_124__(MapName, "pl-credits")), __NFUN_124__(MapName, "pl-outro")), __NFUN_124__(MapName, "pl-outro-ac")))
		{
			return false;
		}
		return true;
		return;
	}

// obj decompile PLGame.PLGameInfo.NeededForThisDay

function NeededForThisDay()
	{
		local @NULL CheckA;

		// End:0xBF
		if(__NFUN_154__(TheGameState.CurrentDay, 6))
		{
			GroupString = __NFUN_235__(string(CheckA.Group));
			// End:0x65
			if(__NFUN_130__(__NFUN_114__(DayBlocker(CheckA), none), __NFUN_153__(__NFUN_126__(GroupString, Days[4].UniqueName), 0)))
			{
				NeededFriday = 1;
			}
			super(P2GameInfoSingle).NeededForThisDay(CheckA, NeededApocalypse, SpecifiedDay);
			Needed = byte(__NFUN_158__(int(NeededFriday), int(NeededApocalypse)));
			// End:0xBC
			if(__NFUN_132__(__NFUN_119__(P2WeaponPickup(CheckA), none), __NFUN_119__(P2AmmoPickup(CheckA), none)))
			{
				Needed = 1;
			}			
		}
		else
		{
			super(P2GameInfoSingle).NeededForThisDay(CheckA, Needed, SpecifiedDay);
		}
		return;
	}

// obj decompile PLGame.PLGameInfo.PostLoadGame

event PostLoadGame()
	{
		super(P2GameInfoSingle).PostLoadGame();
		CheckDudeHeadskin();
		C4ErrandFix();
		return;
	}

// obj decompile PLGame.PLGameInfo.PostTravel

event PostTravel()
	{
		local @NULL PlayerPawn;

		// End:0x16
		if(TheyHateMeMode())
		{
			Days[0] = DayBase'PLGame.DayBase48';
		}
		// End:0x32
		if(__NFUN_176__(GetDifficultyOffset(), float(0)))
		{
			Days[6] = DayBase'PLGame.DayBase55';
		}
		super.PostTravel(PlayerPawn);
		CheckDudeHeadskin();
		return;
	}

// obj decompile PLGame.PLGameInfo.PrepDifficulty

function PrepDifficulty()
	{
		super(P2GameInfoSingle).PrepDifficulty();
		// End:0x2B
		if(__NFUN_119__(TheGameState, none))
		{
			// End:0x2B
			if(IsApocalypse())
			{
				TheGameState.bIsApocalypse = true;
			}
		}
		return;
	}

// obj decompile PLGame.PLGameInfo.RestoreDayAndErrands

function RestoreDayAndErrands()
	{
		super(P2GameInfoSingle).RestoreDayAndErrands();
		// End:0x1C
		if(__NFUN_132__(InNightmareMode(), TheyHateMeMode()))
		{
			return;
		}
		// End:0x59
		if(PLGameState(TheGameState).bKennelHack)
		{
			Days[0].Errands[1].Goals[0] = KennelGoalAfterWiseWang;			
		}
		else
		{
			Days[0].Errands[1].Goals[0] = KennelGoalDefault;
		}
		__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState kennel hack", string(PLGameState(TheGameState).bKennelHack)), ", errand goal is now"), string(Days[0].Errands[1].Goals[0])));
		// End:0x124
		if(PLGameState(TheGameState).bWiseWangHack)
		{
			Days[0].Errands[3].Goals[0] = WiseWangGoalAfterKennel;			
		}
		else
		{
			Days[0].Errands[3].Goals[0] = WiseWangGoalDefault;
		}
		__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState WiseWang hack", string(PLGameState(TheGameState).bWiseWangHack)), ", errand goal is now"), string(Days[0].Errands[3].Goals[0])));
		return;
	}

// obj decompile PLGame.PLGameInfo.RunningApocalypse.BeginState

function BeginState()
	{
		super(Object).BeginState();
		NewCatTime = __NFUN_174__(1.0000000, float(__NFUN_167__(6)));
		CheckForSuperChamp();
		bCurrentMapOkForCats = MapOkForCats(Class'Postal2Extras.P2EUtils'.static.GetCurrentMapFilename(GetPlayer()));
		// End:0x54
		if(__NFUN_129__(bCurrentMapOkForCats))
		{
			bRainingCats = false;
		}
		return;
	}

// obj decompile PLGame.PLGameInfo.SendPlayerTo

function SendPlayerTo()
	{
		local @NULL Player;

		// End:0x1D
		if(__NFUN_154__(TheGameState.CurrentDay, 6))
		{
			bShowHatersDuringLoad = false;
		}
		super(P2GameInfoSingle).SendPlayerTo(Player, URL, bMaybePawnless);
		return;
	}

// obj decompile PLGame.PLGameInfo.Startup.PrepPlayerStartup

function PrepPlayerStartup()
	{
		local @NULL p2p;

		p2p = GetPlayer();
		// End:0x5E
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_129__(bTesting)), __NFUN_114__(p2p.GetCurrentSceneManager(), none)))
		{
			p2p.ForceMapUp();
		}
		// End:0x9A
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_154__(TheGameState.CurrentDay, 4)))
		{
			C4ErrandFix();
		}
		super.PrepPlayerStartup();
		return;
	}

// obj decompile PLGame.PLGameInfo.UpdateMainMenu

function UpdateMainMenu()
	{
		local string NewMenuURL;

		// End:0x5B
		if(__NFUN_123__(ParseLevelName(Level.GetLocalURL()), MainMenuURL))
		{
			// End:0x38
			if(IsApocalypse())
			{
				NewMenuURL = DynamicMainMenuURL[1];				
			}
			else
			{
				NewMenuURL = DynamicMainMenuURL[0];
			}
			default.MainMenuURL = NewMenuURL;
			MainMenuURL = NewMenuURL;
		}
		return;
	}
