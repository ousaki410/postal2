// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.TWPGameInfo.AddController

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

// obj decompile PLGame.TWPGameInfo.C4ErrandFix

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

// obj decompile PLGame.TWPGameInfo.ChangeSkyByDay

function ChangeSkyByDay()
	{
		local @NULL mattrig;

		// End:0x24
		if(IsSecondWeek())
		{
			Day = __NFUN_147__(TheGameState.CurrentDay, 7);			
		}
		else
		{
			// End:0x48
			if(IsWeekend())
			{
				Day = __NFUN_147__(TheGameState.CurrentDay, 5);				
			}
			else
			{
				Day = TheGameState.CurrentDay;
			}
		}
		// End:0x75
		foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'SkyboxTrigger')
		{
			// End:0x75
			break;			
		}		
		// End:0xC3
		if(__NFUN_119__(mattrig, none))
		{
			// End:0xAC
			if(__NFUN_129__(TheGameState.bIsApocalypse))
			{
				mattrig.SetCurrentMaterialSwitch(Day);				
			}
			else
			{
				mattrig.SetCurrentMaterialSwitch(__NFUN_146__(Day, 1));
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.CheckCatRain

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
		// End:0x2DD
		if(__NFUN_130__(bRainingCats, bCurrentMapOkForCats))
		{
			__NFUN_185__(NewCatTime, DeltaTime);
			// End:0x2DD
			if(__NFUN_178__(NewCatTime, float(0)))
			{
				p2p = GetPlayer();
				// End:0x2DD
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
					// End:0x24F
					if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.1000000), IsSecondWeek()))
					{
						catr = __NFUN_278__(Class'PLFX.CowRocket',,, StartLoc, Rotator(Dir));						
					}
					else
					{
						catr = __NFUN_278__(Class'Inventory.CatRocket',,, StartLoc, Rotator(Dir));
					}
					// End:0x2DD
					if(__NFUN_132__(__NFUN_119__(catr, none), __NFUN_119__(awpcat, none)))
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

// obj decompile PLGame.TWPGameInfo.CheckDudeHeadskin

function CheckDudeHeadskin()
	{
		local @NULL TheDude;

		// End:0x35
		foreach __NFUN_313__(Class'PLGame.TWPPostalDude', TheDude)
		{
			TheDude.DudeCheckHeadSkin();
			TheDude.SwapDudeTag(IsSecondWeek());			
		}		
		return;
	}

// obj decompile PLGame.TWPGameInfo.CheckForErrandCompletion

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
		// End:0xDD
		if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), __NFUN_154__(Errand, 1)))
		{
			PLGameState(TheGameState).bWiseWangHack = true;
			Days[7].Errands[3].Goals[0] = WiseWangGoalAfterKennel;
		}
		// End:0x13A
		if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), __NFUN_154__(Errand, 3)))
		{
			PLGameState(TheGameState).bKennelHack = true;
			Days[7].Errands[1].Goals[0] = KennelGoalAfterWiseWang;
		}
		// End:0x1FD
		if(bCompleted)
		{
			__NFUN_165__(TheGameState.ErrandsCompletedToday);
			SaveCompletedErrand(TheGameState.CurrentDay, Errand);
			// End:0x183
			if(__NFUN_114__(ThisPlayer, none))
			{
				ThisPlayer = GetPlayer();
			}
			// End:0x1D9
			if(__NFUN_129__(IsWeekend()))
			{
				// End:0x1C0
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

// obj decompile PLGame.TWPGameInfo.CheckForSuperChamp

function CheckForSuperChamp()
	{
		local @NULL Doge;

		DudePawn = FPSPawn(GetPlayer().Pawn);
		// End:0x34
		if(__NFUN_132__(__NFUN_114__(DudePawn, none), __NFUN_129__(IsSecondWeek())))
		{
			return;
		}
		// End:0x60
		foreach __NFUN_313__(Class'People.DogPawn', Doge)
		{
			// End:0x5F
			if(__NFUN_114__(Doge.Class, SuperChampClass))
			{
				// End:0x60
				break;
			}			
		}		
		// End:0xCA
		if(__NFUN_132__(__NFUN_114__(Doge, none), __NFUN_119__(Doge.Class, SuperChampClass)))
		{
			Doge = __NFUN_278__(SuperChampClass,,, DudePawn.Location, DudePawn.Rotation);
			// End:0xBF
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

// obj decompile PLGame.TWPGameInfo.CrazyCats

function CrazyCats()
	{
		local bool ReturnValue;

		return __NFUN_132__(IsWeekend(), InLudicrousMode());
		return;
	}

// obj decompile PLGame.TWPGameInfo.DudeShouldBeBandaged

function DudeShouldBeBandaged()
	{
		local bool ReturnValue;

		// End:0x3B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(TheGameState, none), __NFUN_153__(TheGameState.CurrentDay, 5)), __NFUN_150__(TheGameState.CurrentDay, 11)))
		{
			return true;
		}
		return false;
		return;
	}

// obj decompile PLGame.TWPGameInfo.EndOfFirstWeek

function EndOfFirstWeek()
	{
		local @NULL Player;

		// End:0x271
		if(__NFUN_154__(TheGameState.startday, 0))
		{
			// End:0x65
			if(__NFUN_153__(TheGameState.CurrentDay, 6))
			{
				// End:0x65
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'GameComplete');
				}
			}
			// End:0xCD
			if(__NFUN_130__(__NFUN_129__(TheGameState.bShovelEndingDQ), __NFUN_153__(TheGameState.PeopleKilled, 30)))
			{
				// End:0xCD
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'ShovelEnding', true);
				}
			}
			TWPGameState(TheGameState).FirstWeekTime = TheGameState.TimeElapsed;
			// End:0x164
			if(__NFUN_130__(__NFUN_178__(TWPGameState(TheGameState).FirstWeekTime, TWPGameState(TheGameState).5400.0000000), __NFUN_129__(VerifySeqTime())))
			{
				// End:0x164
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'SpeedrunEnding', true);
				}
			}
			// End:0x1AA
			if(InHestonmode())
			{
				// End:0x1AA
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'HestonworldEnding', true);
				}
			}
			// End:0x22B
			if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(TheGameState.PeopleKilled, TheGameState.CatsKilled), TheGameState.ElephantsKilled), TheGameState.DogsKilled), 0))
			{
				// End:0x22B
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'JesusEnding', true);
				}
			}
			// End:0x271
			if(InNightmareMode())
			{
				// End:0x271
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'NightmareEnding', true);
				}
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.EndOfGame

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
		// End:0x2DE
		if(__NFUN_154__(TheGameState.startday, 0))
		{
			// End:0x1AD
			if(__NFUN_130__(FinallyOver(), GinallyOver()))
			{
				// End:0x1AD
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'GameComplete');
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLFridayComplete');
				}
			}
			// End:0x232
			if(__NFUN_130__(__NFUN_178__(__NFUN_175__(TheGameState.TimeElapsed, TWPGameState(TheGameState).FirstWeekTime), TWPGameState(TheGameState).6300.0000000), __NFUN_129__(VerifySeqTime())))
			{
				// End:0x232
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLSpeedRun', true);
				}
			}
			// End:0x298
			if(__NFUN_154__(__NFUN_146__(TheGameState.PeopleKilled, TWPGameState(TheGameState).AnimalKills), 0))
			{
				// End:0x298
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Player.GetEntryLevel().EvaluateAchievement(Player, 'PLJesusRun', true);
				}
			}
			// End:0x2DE
			if(InNightmareMode())
			{
				// End:0x2DE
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

// obj decompile PLGame.TWPGameInfo.GameInfoIsNowValid

function GameInfoIsNowValid()
	{
		local @NULL P;

		super(P2GameInfoSingle).GameInfoIsNowValid();
		// End:0x13
		if(__NFUN_129__(IsSecondWeek()))
		{
			return;
		}
		// End:0x20
		if(__NFUN_129__(IsApocalypse()))
		{
			return;
		}
		// End:0x3F8
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', P)
		{
			// End:0xFF
			if(__NFUN_132__(P.__NFUN_303__('PLRWSStaff'), P.__NFUN_303__('PLRWSFollower')))
			{
				// End:0xDD
				if(IsErrandCompleted("KillVince"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0xDA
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
			// End:0x1B8
			if(P.__NFUN_303__('PLZombie'))
			{
				// End:0x196
				if(IsErrandCompleted("KillMikeJ"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x193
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
			// End:0x270
			if(P.__NFUN_303__('Farcii'))
			{
				// End:0x24E
				if(IsErrandCompleted("KillZack"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x24B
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
			// End:0x328
			if(P.__NFUN_303__('Colemen'))
			{
				// End:0x306
				if(IsErrandCompleted("KillGary"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x303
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
			// End:0x3F7
			if(__NFUN_132__(P.__NFUN_303__('PLFanatics'), P.__NFUN_303__('PLKumquat')))
			{
				// End:0x3D5
				if(IsErrandCompleted("KillOsama"))
				{
					P.bPlayerIsEnemy = false;
					P.bPlayerIsFriend = true;
					// End:0x3D2
					if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
					{
						P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
					}
					// End:0x3F7
					continue;
				}
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}			
		}		
		return;
	}

// obj decompile PLGame.TWPGameInfo.GetDayName

function GetDayName()
	{
		local string ReturnValue;

		DayDescription = GetCurrentDayBase().Description;
		// End:0x36
		if(IsSecondWeek())
		{
			return DayNames[TheGameState.CurrentDay];			
		}
		else
		{
			i = 0;
			J0x3D:

			// End:0x86 [Loop If]
			if(__NFUN_150__(i, DayNames.Length))
			{
				strcheck = __NFUN_126__(DayDescription, default.DayNames[i]);
				// End:0x7C
				if(__NFUN_153__(strcheck, 0))
				{
					return DayNames[i];
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x3D;
			}
		}
		return DayDescription;
		return;
	}

// obj decompile PLGame.TWPGameInfo.GetDudeNewsComment

function GetDudeNewsComment()
	{
		local @NULL ReturnValue;

		// End:0x51
		if(TheGameState.bIsApocalypse)
		{
			// End:0x36
			if(IsSecondWeek())
			{
				return Sound(DynamicLoadObject(string(PLApocalypseComment), Class'Engine.Sound'));				
			}
			else
			{
				return Sound(DynamicLoadObject(string(ApocalypseComment), Class'Engine.Sound'));
			}			
		}
		else
		{
			return GetCurrentDayBase().GetDudeNewsComment();
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.GetNewsTexture

function GetNewsTexture()
	{
		local @NULL ReturnValue;

		// End:0x51
		if(TheGameState.bIsApocalypse)
		{
			// End:0x36
			if(IsSecondWeek())
			{
				return Texture(DynamicLoadObject(string(PLApocalypseTex), Class'Engine.Texture'));				
			}
			else
			{
				return Texture(DynamicLoadObject(string(ApocalypseTex), Class'Engine.Texture'));
			}			
		}
		else
		{
			TheGameState.ReadNewsToday();
			return GetCurrentDayBase().GetNewsTexture();
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.GetTWPInfo

exec function GetTWPInfo()
	{
		GetPlayer().ClientMessage(__NFUN_168__("GameInfo.bIsSecondWeek:", string(bIsSecondWeek)));
		// End:0x84
		if(__NFUN_153__(TheGameState.CurrentDay, 7))
		{
			GetPlayer().ClientMessage(__NFUN_168__("GameState.CurrentDay", ">= DAY_PLMONDAY"));			
		}
		else
		{
			GetPlayer().ClientMessage(__NFUN_168__("GameState.CurrentDay", "< DAY_PLMONDAY"));
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.HackScriptedSequences

function HackScriptedSequences()
	{
		local int i;

		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "HackScriptedSequences("), string(IsSecondWeek())), "), bSequencesHackDone="), string(bSequencesHackDone)));
		// End:0x65
		if(__NFUN_132__(__NFUN_129__(IsSecondWeek()), bSequencesHackDone))
		{
			return;
		}
		WeekDays = 7;
		__NFUN_231__(__NFUN_168__(string(self), "Hacking Scripted Triggers..."));
		// End:0x1FF
		foreach __NFUN_304__(Class'FPSGame.ScriptedTrigger', aScriptedTrigger)
		{
			// End:0x1FE
			if(__NFUN_119__(aScriptedTrigger, none))
			{
				i = 0;
				J0xB4:

				// End:0x1FE [Loop If]
				if(__NFUN_150__(i, aScriptedTrigger.Actions.Length))
				{
					// End:0x1F4
					if(__NFUN_130__(__NFUN_119__(ACTION_IfGameState(aScriptedTrigger.Actions[i]), none), __NFUN_154__(int(ACTION_IfGameState(aScriptedTrigger.Actions[i]).test), 3)))
					{
						OldDayNumber = ACTION_IfGameState(aScriptedTrigger.Actions[i]).Number;
						// End:0x1CB
						if(__NFUN_152__(OldDayNumber, 7))
						{
							NewDayNumber = __NFUN_146__(OldDayNumber, WeekDays);
							ACTION_IfGameState(aScriptedTrigger.Actions[i]).Number = NewDayNumber;
							__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedTrigger), "Hacked day number check from"), string(OldDayNumber)), "to"), string(NewDayNumber)));
							// [Explicit Continue]
							goto J0x1F4;
						}
						__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedTrigger), "day number is"), string(OldDayNumber)), "!?"));
					}
					J0x1F4:

					__NFUN_165__(i);
					// [Loop Continue]
					goto J0xB4;
				}
			}			
		}		
		__NFUN_231__(__NFUN_168__(string(self), "Hacking Scripted Sequences..."));
		// End:0x3A5
		foreach __NFUN_304__(Class'FPSGame.ScriptedSequence', aScriptedSequence)
		{
			// End:0x3A4
			if(__NFUN_130__(__NFUN_119__(aScriptedSequence, none), __NFUN_114__(ScriptedTrigger(aScriptedSequence), none)))
			{
				i = 0;
				J0x25A:

				// End:0x3A4 [Loop If]
				if(__NFUN_150__(i, aScriptedSequence.Actions.Length))
				{
					// End:0x39A
					if(__NFUN_130__(__NFUN_119__(ACTION_IfGameState(aScriptedSequence.Actions[i]), none), __NFUN_154__(int(ACTION_IfGameState(aScriptedSequence.Actions[i]).test), 3)))
					{
						OldDayNumber = ACTION_IfGameState(aScriptedSequence.Actions[i]).Number;
						// End:0x371
						if(__NFUN_152__(OldDayNumber, 7))
						{
							NewDayNumber = __NFUN_146__(OldDayNumber, WeekDays);
							ACTION_IfGameState(aScriptedSequence.Actions[i]).Number = NewDayNumber;
							__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedSequence), "Hacked day number check from"), string(OldDayNumber)), "to"), string(NewDayNumber)));
							// [Explicit Continue]
							goto J0x39A;
						}
						__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedSequence), "day number is"), string(OldDayNumber)), "!?"));
					}
					J0x39A:

					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x25A;
				}
			}			
		}		
		bSequencesHackDone = true;
		return;
	}

// obj decompile PLGame.TWPGameInfo.InitGame

event InitGame()
	{
		local string Options;

		super(P2GameInfoSingle).InitGame(Options, Error);
		bIsSecondWeek = Class'PLGame.TWPGameInfo'.default.bIsSecondWeek;
		HackScriptedSequences();
		return;
	}

// obj decompile PLGame.TWPGameInfo.IsApocalypse

function IsApocalypse()
	{
		local bool ReturnValue;

		// End:0x17
		if(__NFUN_154__(TheGameState.CurrentDay, 13))
		{
			return true;
		}
		return false;
		return;
	}

// obj decompile PLGame.TWPGameInfo.IsSecondWeek

function IsSecondWeek()
	{
		local bool ReturnValue;

		// End:0x21
		if(__NFUN_119__(TheGameState, none))
		{
			return __NFUN_153__(TheGameState.CurrentDay, 7);			
		}
		else
		{
			return bIsSecondWeek;
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.IsWeekend

function IsWeekend()
	{
		local bool ReturnValue;

		return __NFUN_132__(__NFUN_154__(TheGameState.CurrentDay, 5), __NFUN_154__(TheGameState.CurrentDay, 6));
		return;
	}

// obj decompile PLGame.TWPGameInfo.MapOkForCats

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

// obj decompile PLGame.TWPGameInfo.NeededForThisDay

function NeededForThisDay()
	{
		local @NULL CheckA;

		// End:0xBF
		if(__NFUN_154__(TheGameState.CurrentDay, 13))
		{
			GroupString = __NFUN_235__(string(CheckA.Group));
			// End:0x65
			if(__NFUN_130__(__NFUN_114__(DayBlocker(CheckA), none), __NFUN_153__(__NFUN_126__(GroupString, Days[11].UniqueName), 0)))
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

// obj decompile PLGame.TWPGameInfo.PostLoadGame

event PostLoadGame()
	{
		super(GameSinglePlayer).PostLoadGame();
		CheckDudeHeadskin();
		C4ErrandFix();
		// End:0x3F
		if(__NFUN_130__(__NFUN_119__(TheGameState, none), __NFUN_153__(TheGameState.CurrentDay, 7)))
		{
			default.bIsSecondWeek = true;			
		}
		else
		{
			default.bIsSecondWeek = false;
		}
		HackScriptedSequences();
		return;
	}

// obj decompile PLGame.TWPGameInfo.PostTravel

event PostTravel()
	{
		local @NULL PlayerPawn;

		// End:0x17
		if(TheyHateMeMode())
		{
			Days[7] = DayBase'PLGame.DayBase48';
		}
		// End:0x33
		if(__NFUN_176__(GetDifficultyOffset(), float(0)))
		{
			Days[13] = DayBase'PLGame.DayBase55';
		}
		super(GameSinglePlayer).PostTravel(PlayerPawn);
		CheckDudeHeadskin();
		// End:0x89
		if(__NFUN_119__(TheGameState, none))
		{
			// End:0x89
			if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), TheGameState.bFirstLevelOfDay))
			{
				TheGameState.CurrentHaters.Length = 0;
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.PrepDifficulty

function PrepDifficulty()
	{
		super(P2GameInfoSingle).PrepDifficulty();
		// End:0x70
		if(__NFUN_119__(TheGameState, none))
		{
			// End:0x2B
			if(IsApocalypse())
			{
				TheGameState.bIsApocalypse = true;
			}
			// End:0x70
			if(__NFUN_153__(TheGameState.CurrentDay, 7))
			{
				bIsSecondWeek = true;
				ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "PLGame.TWPGameInfo"), string(true)));
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.RestoreDayAndErrands

function RestoreDayAndErrands()
	{
		super(P2GameInfoSingle).RestoreDayAndErrands();
		// End:0x1C
		if(__NFUN_132__(InNightmareMode(), TheyHateMeMode()))
		{
			return;
		}
		// End:0x5A
		if(PLGameState(TheGameState).bKennelHack)
		{
			Days[7].Errands[1].Goals[0] = KennelGoalAfterWiseWang;			
		}
		else
		{
			Days[7].Errands[1].Goals[0] = KennelGoalDefault;
		}
		__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState kennel hack", string(PLGameState(TheGameState).bKennelHack)), ", errand goal is now"), string(Days[7].Errands[1].Goals[0])));
		// End:0x128
		if(PLGameState(TheGameState).bWiseWangHack)
		{
			Days[7].Errands[3].Goals[0] = WiseWangGoalAfterKennel;			
		}
		else
		{
			Days[7].Errands[3].Goals[0] = WiseWangGoalDefault;
		}
		__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState WiseWang hack", string(PLGameState(TheGameState).bWiseWangHack)), ", errand goal is now"), string(Days[7].Errands[3].Goals[0])));
		return;
	}

// obj decompile PLGame.TWPGameInfo.RunningApocalypse.BeginState

function BeginState()
	{
		super.BeginState();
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

// obj decompile PLGame.TWPGameInfo.SendPlayerTo

function SendPlayerTo()
	{
		local @NULL Player;

		// End:0x1D
		if(__NFUN_154__(TheGameState.CurrentDay, 13))
		{
			bShowHatersDuringLoad = false;
		}
		super(P2GameInfoSingle).SendPlayerTo(Player, URL, bMaybePawnless);
		return;
	}

// obj decompile PLGame.TWPGameInfo.SendPlayerToJail

function SendPlayerToJail()
	{
		local @NULL Player;

		// End:0x63
		if(__NFUN_130__(__NFUN_122__(JailURL, ""), __NFUN_122__(Days[TheGameState.CurrentDay].JailURL, "")))
		{
			P2RootWindow(Player.Player.InteractionMaster.BaseMenu).ArrestedDemo();
			return;
		}
		// End:0x94
		if(__NFUN_150__(TheGameState.JailCellNumber, TheGameState.LastJailCellNumber))
		{
			__NFUN_165__(TheGameState.JailCellNumber);
		}
		TheGameState.bSendingPlayerToJail = true;
		__NFUN_165__(TheGameState.TimesArrested);
		TheGameState.bTakePlayerInventory = true;
		ppawn = P2Pawn(Player.Pawn);
		// End:0x12E
		if(__NFUN_130__(__NFUN_119__(ppawn, none), __NFUN_176__(float(ppawn.Health), ppawn.HealthMax)))
		{
			ppawn.Health = int(ppawn.HealthMax);
		}
		TheGameState.ResetCopRadioTime();
		// End:0x1A7
		if(__NFUN_123__(Days[TheGameState.CurrentDay].JailURL, ""))
		{
			SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(Days[TheGameState.CurrentDay].JailURL, string(TheGameState.JailCellNumber)), "?peer"));			
		}
		else
		{
			// End:0x1E0
			if(IsSecondWeek())
			{
				SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(string(PLJailURL), string(TheGameState.JailCellNumber)), "?peer"));				
			}
			else
			{
				SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(JailURL, string(TheGameState.JailCellNumber)), "?peer"));
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameInfo.Startup.PrepPlayerStartup

function PrepPlayerStartup()
	{
		local @NULL p2p;

		p2p = GetPlayer();
		// End:0x67
		if(IsSecondWeek())
		{
			// End:0x67
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_129__(bTesting)), __NFUN_114__(p2p.GetCurrentSceneManager(), none)))
			{
				p2p.ForceMapUp();
			}
		}
		// End:0xA3
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_154__(TheGameState.CurrentDay, 4)))
		{
			C4ErrandFix();
		}
		super.PrepPlayerStartup();
		return;
	}

// obj decompile PLGame.TWPGameInfo.TwoWeeksGame

function TwoWeeksGame()
	{
		local bool ReturnValue;

		return true;
		return;
	}
