Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	// End:0x5E
	if(__NFUN_119__(TheGameState, none))
	{
		bLoadedSavedGame = true;
		__NFUN_231__(__NFUN_112__(string(self), " PostTravel(): Loaded a saved game (using the loaded GameState)"));		
	}
	else
	{
		TheGameState = GameState(PlayerPawn.FindInventoryType(GameStateClass));
		// End:0x221
		if(__NFUN_119__(TheGameState, none))
		{
			PlayerPawn.DeleteInventory(TheGameState);
			// End:0x1C8
			if(__NFUN_119__(PlayerPawn.FindInventoryType(Class'Postal2Game.GameState'), none))
			{
				GroundhogDayGameState = GameState(PlayerPawn.FindInventoryType(Class'Postal2Game.GameState'));
				TheGameState = __NFUN_278__(GameStateClass);
				PlayerPawn.DeleteInventory(GroundhogDayGameState);
				__NFUN_231__(__NFUN_112__(string(self), " PostTravel(): Continuing existing game (Groundhog Day Glitch: got old GameState from player inventory)"));
				ConvertToNewGameState(GroundhogDayGameState);
				GroundhogDayGameState.__NFUN_279__();
				__NFUN_231__(__NFUN_112__(string(self), " Deleted old GameState, all info now in proper GameState class"));				
			}
			else
			{
				__NFUN_231__(__NFUN_112__(string(self), " PostTravel(): Continuing existing game (got GameState from player inventory)"));
			}			
		}
		else
		{
			__NFUN_231__(__NFUN_112__(string(self), " PostTravel(): Starting new game (creating new GameState)"));
			TheGameState = __NFUN_278__(GameStateClass);
			// End:0x29F
			if(__NFUN_132__(IsMainMenuMap(), IsIntroMap()))
			{
				TheGameState.bPreGameMode = true;
				SetupDifficultyOnce();				
			}
			else
			{
				bTesting = true;
				TheGameState.bChangeDayPostTravel = true;
				// End:0x2E7
				if(__NFUN_155__(ForceDayOnStartup, -1))
				{
					TheGameState.NextDay = __NFUN_147__(ForceDayOnStartup, 1);
					SetDayAtLaunch();					
				}
				else
				{
					TheGameState.NextDay = 0;
				}
				TheGameState.PlayerCheated("Testing maps via command line");
				TheGameState.TimeStart = Level.GetMillisecondsNow();
				TheGameState.PreTravelTime = TheGameState.TimeStart;
				P2RootWindow(GetPlayer().Player.InteractionMaster.BaseMenu).StartingGame();
				MostRecentGameSlot = -1;
				SetupDifficultyOnce();
			}
		}
		// End:0x3C8
		if(bWorkshopGame)
		{
			TheGameState.PlayerCheated("Workshop game");
		}
		// End:0x3E2
		if(bEGameStart)
		{
			TheGameState.bEGameStart = true;
		}
		// End:0x401
		if(IsHoliday('NightMode'))
		{
			TheGameState.bNightMode = true;
		}
		TestMutator = BaseMutator;
		J0x40C:

		// End:0x473 [Loop If]
		if(__NFUN_119__(TestMutator, none))
		{
			// End:0x45C
			if(__NFUN_123__(string(TestMutator.Class), MutatorClass))
			{
				TheGameState.PlayerCheated("Using Workshop game mod");
				// [Explicit Break]
				goto J0x473;
			}
			TestMutator = TestMutator.NextMutator;
			// [Loop Continue]
			goto J0x40C;
		}
		J0x473:

		// End:0x7C2
		if(TheGameState.bChangeDayPostTravel)
		{
			// End:0x4BC
			if(__NFUN_154__(NextDay(), 0))
			{
				TheGameState.bFirstLevelOfGame = true;
				TheGameState.bPreGameMode = false;
				CheckForValidErrandGoals();				
			}
			else
			{
				// End:0x733
				if(TheGameState.bStartDayPostTravel)
				{
					TheGameState.bFirstLevelOfGame = false;
					TheGameState.bFirstLevelOfDay = true;
					TheGameState.bPreGameMode = false;
					GetLoadOut(TheGameState.startday);
					Days[0].AddInStartingInventory(PlayerPawn);
					i = 0;
					J0x532:

					// End:0x56E [Loop If]
					if(__NFUN_150__(i, TheGameState.startday))
					{
						Days[i].TakeInventoryFromPlayer(PlayerPawn);
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x532;
					}
					// End:0x640
					if(__NFUN_130__(TwoWeeksGame(), __NFUN_153__(TheGameState.startday, 7)))
					{
						Days[7].AddInStartingInventory(PlayerPawn);
						// End:0x63D
						if(__NFUN_151__(TheGameState.startday, 7))
						{
							iDay = 7;
							J0x5C2:

							// End:0x63D [Loop If]
							if(__NFUN_150__(iDay, TheGameState.startday))
							{
								i = 0;
								J0x5E1:

								// End:0x633 [Loop If]
								if(__NFUN_150__(i, Days[iDay].Errands.Length))
								{
									SetThisErrandComplete(Days[iDay].Errands[i].UniqueName);
									__NFUN_165__(i);
									// [Loop Continue]
									goto J0x5E1;
								}
								__NFUN_165__(iDay);
								// [Loop Continue]
								goto J0x5C2;
							}
						}						
					}
					else
					{
						iDay = 0;
						J0x647:

						// End:0x6C2 [Loop If]
						if(__NFUN_150__(iDay, TheGameState.startday))
						{
							i = 0;
							J0x666:

							// End:0x6B8 [Loop If]
							if(__NFUN_150__(i, Days[iDay].Errands.Length))
							{
								SetThisErrandComplete(Days[iDay].Errands[i].UniqueName);
								__NFUN_165__(i);
								// [Loop Continue]
								goto J0x666;
							}
							__NFUN_165__(iDay);
							// [Loop Continue]
							goto J0x647;
						}
					}
					i = 0;
					J0x6C9:

					// End:0x708 [Loop If]
					if(__NFUN_150__(i, TheGameState.CurrentHaters.Length))
					{
						TheGameState.CurrentHaters[i].Revealed = 1;
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x6C9;
					}
					TheGameState.bAddedNewHaters = false;
					CheckForValidErrandGoals();
					TheGameState.bStartDayPostTravel = false;					
				}
				else
				{
					TheGameState.bFirstLevelOfGame = false;
					Days[TheGameState.CurrentDay].TakeInventoryFromPlayer(PlayerPawn);
				}
			}
			TheGameState.CurrentDay = NextDay();
			TheGameState.bFirstLevelOfDay = true;
			TheGameState.ErrandsCompletedToday = 0;
			TheGameState.bChangeDayPostTravel = false;
			TheGameState.bChangeDayForDebug = false;			
		}
		else
		{
			TheGameState.bFirstLevelOfDay = false;
		}
		HolidaySpawnerClass = Class<HolidaySpawnerBase>(DynamicLoadObject(HolidaySpawnerClassName, Class'Core.Class'));
		// End:0x814
		if(__NFUN_130__(__NFUN_114__(HolidaySpawner, none), __NFUN_119__(HolidaySpawnerClass, none)))
		{
			HolidaySpawner = __NFUN_278__(HolidaySpawnerClass);
		}
		GameInfoIsNowValid();
		TheGameState.PostLevelChange(PlayerPawn, ParseLevelName(Level.GetLocalURL()));
		MostRecentGameSlot = TheGameState.MostRecentGameSlot;
		RestoreDayAndErrands();
		TheGameState.RestoreAllTeleportedPawns(PlayerPawn);
		// End:0x8B5
		if(TheGameState.bFirstLevelOfDay)
		{
			Days[TheGameState.CurrentDay].AddInStartingInventory(PlayerPawn);
			TheGameState.ClearDailyDynamicVariables();
		}
		// End:0x8E6
		if(bContraMode)
		{
			P2Player(PlayerPawn.Controller).ContraCode();
			bContraMode = false;
			__NFUN_536__();
		}
		BaseMod.PostTravel(PlayerPawn);
		UpdateMainMenu();
		PostTravelForHolidays(PlayerPawn);
		bDoAutoSave = false;
		// End:0x988
		if(__NFUN_130__(__NFUN_129__(Level.IsDemoBuild()), __NFUN_129__(IsFinishedDayMap())))
		{
			// End:0x988
			if(__NFUN_132__(__NFUN_130__(bUseAutoSave, __NFUN_129__(IsPreGame())), TheGameState.bFirstLevelOfDay))
			{
				bDoAutoSave = true;
				AutoSaveSlot = 21;
				// End:0x988
				if(TheGameState.bFirstLevelOfDay)
				{
					bForcedAutoSave = true;
				}
			}
		}
	}
	return;
}
