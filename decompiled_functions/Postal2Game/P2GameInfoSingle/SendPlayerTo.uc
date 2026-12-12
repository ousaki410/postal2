Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SendPlayerTo'
function SendPlayerTo()
{
	local @NULL Player;

	// End:0x31
	if(__NFUN_122__(URL, MainMenuURL))
	{
		URL = __NFUN_112__(URL, "?Mutator=?Workshop=");
	}
	// End:0x51
	if(__NFUN_114__(TheGameState, none))
	{
		__NFUN_232__("TheGameState=none");
	}
	// End:0x6B
	if(__NFUN_114__(Player, none))
	{
		__NFUN_232__("player=none");
	}
	// End:0xA0
	if(__NFUN_130__(__NFUN_114__(Player.Pawn, none), __NFUN_129__(bMaybePawnless)))
	{
		__NFUN_232__("player.pawn=none");
	}
	// End:0x1DF
	if(__NFUN_130__(TheGameState.bTakePlayerInventory, __NFUN_129__(bMaybePawnless)))
	{
		// End:0x14E
		foreach __NFUN_313__(Class'Postal2Game.P2PowerupPickup', powerpick)
		{
			// End:0x14D
			if(powerpick.bForTransferOnly)
			{
				Copy = powerpick.SpawnCopy(Player.Pawn);
				powerpick.AnnouncePickup(Player.Pawn);
				Copy.PickupFunction(Player.Pawn);
				powerpick.SetRespawn();
			}			
		}		
		// End:0x1DE
		foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', weaponpick)
		{
			// End:0x1DD
			if(weaponpick.bForTransferOnly)
			{
				Copy = weaponpick.SpawnCopy(Player.Pawn);
				weaponpick.AnnouncePickup(Player.Pawn);
				Copy.PickupFunction(Player.Pawn);
				weaponpick.SetRespawn();
			}			
		}		
	}
	BaseMod.super(P2GameInfoSingle).SendPlayerTo(Player, URL, bMaybePawnless);
	// End:0x330
	if(TheGameState.bNightMode)
	{
		peer = __NFUN_126__(URL, "?peer");
		// End:0x244
		if(__NFUN_153__(peer, 0))
		{
			BaseURL = __NFUN_128__(URL, peer);			
		}
		else
		{
			BaseURL = URL;
		}
		pound = __NFUN_126__(BaseURL, "#");
		// End:0x29D
		if(__NFUN_153__(pound, 0))
		{
			MapName = __NFUN_128__(BaseURL, pound);
			TelepadName = __NFUN_234__(BaseURL, __NFUN_147__(__NFUN_147__(__NFUN_125__(BaseURL), pound), 1));			
		}
		else
		{
			MapName = BaseURL;
		}
		// End:0x2D9
		if(DoesMapExist(__NFUN_112__(__NFUN_112__("ngt-", MapName), ".fuk")))
		{
			MapName = __NFUN_112__("ngt-", MapName);
		}
		// End:0x2F1
		if(__NFUN_153__(peer, 0))
		{
			peerstr = "?peer";
		}
		// End:0x31E
		if(__NFUN_123__(TelepadName, ""))
		{
			URL = __NFUN_112__(__NFUN_112__(__NFUN_112__(MapName, "#"), TelepadName), peerstr);			
		}
		else
		{
			URL = __NFUN_112__(MapName, peerstr);
		}
	}
	P2Player(Player).PreTravel();
	// End:0x440
	if(__NFUN_130__(__NFUN_129__(bQuitting), __NFUN_119__(Player.Pawn, none)))
	{
		TheGameState.MostRecentGameSlot = MostRecentGameSlot;
		TheGameState.PreLevelChange(P2Player(Player).MyPawn, ParseLevelName(Level.GetLocalURL()));
		// End:0x411
		if(Player.Pawn.AddInventory(TheGameState))
		{
			__NFUN_231__(__NFUN_168__(string(self), "SendPlayerTo(): added GameState to player's inventory"));			
		}
		else
		{
			__NFUN_232__("failed to add GameState to player inventory");
		}
	}
	Player.myHUD.bHideHUD = true;
	// End:0x47E
	if(bForceNoLoadingScreen)
	{
		bForceNoLoadingScreen = false;
		SendPlayerEx(Player, URL);		
	}
	else
	{
		// End:0x4E3
		if(__NFUN_119__(ForcedLoadTex, none))
		{
			// End:0x4B3
			if(bForceNoLoadFade)
			{
				P2Player(Player).DisplayLoadForcedNoFade(ForcedLoadTex, URL);				
			}
			else
			{
				P2Player(Player).DisplayLoadForced(ForcedLoadTex, URL);
			}
			ForcedLoadTex = none;
			bForceNoLoadFade = false;			
		}
		else
		{
			// End:0x508
			if(bShowErrandsDuringLoad)
			{
				P2Player(Player).DisplayMapErrands(URL);				
			}
			else
			{
				// End:0x53A
				if(__NFUN_130__(bShowHatersDuringLoad, __NFUN_129__(TheyHateMeMode())))
				{
					P2Player(Player).DisplayMapHaters(URL);					
				}
				else
				{
					// End:0x56A
					if(bShowDayDuringLoad)
					{
						P2Player(Player).DisplayLoad(Days[DayToShowDuringLoad], URL);						
					}
					else
					{
						// End:0x59F
						if(TheGameState.bPreGameMode)
						{
							P2Player(Player).DisplayLoad(Days[0], URL);							
						}
						else
						{
							// End:0x5D9
							if(TheGameState.bChangeDayPostTravel)
							{
								P2Player(Player).DisplayLoad(Days[NextDay()], URL);								
							}
							else
							{
								// End:0x5FE
								if(bShowStatsDuringLoad)
								{
									P2Player(Player).DisplayStats(URL);									
								}
								else
								{
									// End:0x62D
									if(bCrossOutErrandDuringLoad)
									{
										P2Player(Player).DisplayMapCrossOut(ErrandCompletedDuringLoad, 'None', URL);										
									}
									else
									{
										SendPlayerEx(Player, URL);
									}
								}
							}
						}
					}
				}
			}
		}
	}
	TheGameState = none;
	__NFUN_231__(__NFUN_168__(string(self), "SendPlayerTo(): discarded TheGameState"));
	return;
}
