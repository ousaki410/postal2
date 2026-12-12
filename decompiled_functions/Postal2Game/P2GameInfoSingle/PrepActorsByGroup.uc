Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PrepActorsByGroup'
function PrepActorsByGroup()
{
	local @NULL CheckA;

	bEnhanced = VerifySeqTime();
	// End:0x3C8
	foreach __NFUN_304__(Class'Engine.Actor', CheckA)
	{
		CheckStaticMesh(StaticMeshActor(CheckA));
		NeededForThisDay(CheckA, NeededForDay, SpecifiedDay);
		NeededForHoliday(CheckA, NeedForHoliday);
		NeededForClassicGame(CheckA, NeedForClassicGame);
		NeededForThisStringBool(CheckA, TheGameState.bNiceDude, "GOODGUY", "BADGUY", NeededForDude);
		NeededForThisStringBool(CheckA, InEasyMode(), "EASY_", "HARD_", NeededForDifficulty);
		NeededForThisDetail(CheckA, NeededForDetail);
		Needed = byte(__NFUN_156__(__NFUN_156__(__NFUN_156__(__NFUN_156__(__NFUN_156__(int(NeededForDay), int(NeededForDude)), int(NeededForDifficulty)), int(NeededForDetail)), int(NeedForHoliday)), int(NeedForClassicGame)));
		// End:0x25A
		if(__NFUN_154__(int(Needed), 0))
		{
			// End:0x243
			if(__NFUN_114__(PlayerStart(CheckA), none))
			{
				// End:0x141
				if(__NFUN_119__(Telepad(CheckA), none))
				{
					CheckA.__NFUN_262__(false, false, false);					
				}
				else
				{
					// End:0x16A
					if(__NFUN_119__(PathNode(CheckA), none))
					{
						PathNode(CheckA).bBlocked = true;						
					}
					else
					{
						// End:0x194
						if(__NFUN_119__(P2WeaponPickup(CheckA), none))
						{
							// End:0x191
							if(__NFUN_129__(bEnhanced))
							{
								CheckA.__NFUN_279__();
							}							
						}
						else
						{
							// End:0x1F1
							if(__NFUN_119__(DayBlocker(CheckA), none))
							{
								// End:0x1CC
								if(__NFUN_129__(DayBlocker(CheckA).bDestroyOnDayNeeded))
								{
									CheckA.__NFUN_279__();									
								}
								else
								{
									CheckA.bBlockNonZeroExtentTraces = true;
									CheckA.bBlockZeroExtentTraces = true;
								}								
							}
							else
							{
								// End:0x234
								if(__NFUN_119__(Pawn(CheckA), none))
								{
									// End:0x234
									if(__NFUN_119__(Pawn(CheckA).Controller, none))
									{
										Pawn(CheckA).Controller.__NFUN_279__();
									}
								}
								CheckA.__NFUN_279__();
							}
						}
					}
				}				
			}
			else
			{
				PlayerStart(CheckA).__NFUN_262__(false, false, false);
			}			
		}
		else
		{
			// End:0x283
			if(__NFUN_119__(PathNode(CheckA), none))
			{
				PathNode(CheckA).bBlocked = false;				
			}
			else
			{
				// End:0x2DE
				if(__NFUN_119__(DayBlocker(CheckA), none))
				{
					// End:0x2B9
					if(DayBlocker(CheckA).bDestroyOnDayNeeded)
					{
						CheckA.__NFUN_279__();						
					}
					else
					{
						CheckA.bBlockNonZeroExtentTraces = true;
						CheckA.bBlockZeroExtentTraces = true;
					}					
				}
				else
				{
					// End:0x369
					if(__NFUN_119__(FPSPawn(CheckA), none))
					{
						FPSPawn(CheckA).SetForDifficulty(byte(GameDifficulty));
						// End:0x366
						if(__NFUN_129__(FPSPawn(CheckA).bPlayer))
						{
							// End:0x33D
							if(__NFUN_114__(FirstPawn, none))
							{
								FirstPawn = FPSPawn(CheckA);
							}
							FPSPawn(CheckA).StasisPartner = LastPawn;
							LastPawn = FPSPawn(CheckA);
						}						
					}
					else
					{
						// End:0x389
						if(__NFUN_119__(Spawner(CheckA), none))
						{
							PreloadSpawnerAssets(Spawner(CheckA));
						}
					}
				}
			}
		}
		// End:0x3C7
		if(__NFUN_132__(__NFUN_119__(P2WeaponPickup(CheckA), none), __NFUN_119__(P2AmmoPickup(CheckA), none)))
		{
			// End:0x3C7
			if(__NFUN_129__(AllowedInClassicGame(CheckA)))
			{
				CheckA.__NFUN_279__();
			}
		}		
	}	
	// End:0x3E8
	if(__NFUN_119__(FirstPawn, none))
	{
		FirstPawn.StasisPartner = LastPawn;
	}
	return;
}
