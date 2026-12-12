Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.Login'
event Login()
{
	local string Portal;

	bSpectator = __NFUN_124__(ParseOption(Options, "SpectatorOnly"), "true");
	bAdmin = AccessControl.CheckOptionsAdmin(Options);
	// End:0x76
	if(__NFUN_130__(__NFUN_129__(bAdmin), AtCapacity(bSpectator)))
	{
		Error = GameMessageClass.default.MaxedOutMessage;
		return none;
	}
	// End:0x93
	if(__NFUN_130__(bAdmin, AtCapacity(false)))
	{
		bSpectator = true;
	}
	BaseMutator.ModifyLogin(Portal, Options);
	InName = __NFUN_128__(ParseOption(Options, "Name"), 20);
	InTeam = byte(GetIntOption(Options, "Team", 255));
	InPassword = ParseOption(Options, "Password");
	InChecksum = ParseOption(Options, "Checksum");
	bMapPreview = __NFUN_124__(ParseOption(Options, "MapPreview"), "true");
	__NFUN_231__(__NFUN_168__("Login:", InName));
	InTeam = PickTeam(InTeam, none);
	// End:0x1D4
	if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), bMapPreview))
	{
		// End:0x1A9
		foreach __NFUN_304__(Class'Engine.NavigationPoint', StartSpot)
		{
			// End:0x1A8
			if(__NFUN_119__(MapPreviewPoint(StartSpot), none))
			{
				// End:0x1A9
				break;
			}			
		}		
		// End:0x1D1
		if(__NFUN_114__(MapPreviewPoint(StartSpot), none))
		{
			StartSpot = FindPlayerStart(none, InTeam, Portal);
		}		
	}
	else
	{
		StartSpot = FindPlayerStart(none, InTeam, Portal);
	}
	// End:0x20C
	if(__NFUN_114__(StartSpot, none))
	{
		Error = GameMessageClass.default.FailedPlaceMessage;
		return none;
	}
	// End:0x232
	if(__NFUN_114__(PlayerControllerClass, none))
	{
		PlayerControllerClass = Class<PlayerController>(DynamicLoadObject(PlayerControllerClassName, Class'Core.Class'));
	}
	NewPlayer = __NFUN_278__(PlayerControllerClass,,, StartSpot.Location, StartSpot.Rotation);
	// End:0x2B6
	if(__NFUN_114__(NewPlayer, none))
	{
		__NFUN_231__(__NFUN_112__("Couldn't spawn player controller of class ", string(PlayerControllerClass)));
		Error = GameMessageClass.default.FailedSpawnMessage;
		return none;
	}
	NewPlayer.StartSpot = StartSpot;
	NewPlayer.GameReplicationInfo = GameReplicationInfo;
	NewPlayer.__NFUN_113__('Spectating');
	// End:0x305
	if(__NFUN_122__(InName, ""))
	{
		InName = DefaultPlayerName;
	}
	// End:0x352
	if(__NFUN_132__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_122__(NewPlayer.PlayerReplicationInfo.PlayerName, DefaultPlayerName)))
	{
		ChangeName(NewPlayer, InName, false);
	}
	// End:0x3F2
	if(__NFUN_132__(bSpectator, NewPlayer.PlayerReplicationInfo.bOnlySpectator))
	{
		NewPlayer.PlayerReplicationInfo.bOnlySpectator = true;
		NewPlayer.PlayerReplicationInfo.bIsSpectator = true;
		NewPlayer.PlayerReplicationInfo.bOutOfLives = true;
		NewPlayer.PlayerReplicationInfo.PlayerID = __NFUN_165__(CurrentID);
		__NFUN_165__(NumSpectators);
		return NewPlayer;
	}
	InClass = ParseOption(Options, "Class");
	// End:0x450
	if(__NFUN_123__(InClass, ""))
	{
		DesiredPawnClass = Class<Pawn>(DynamicLoadObject(InClass, Class'Core.Class'));
		// End:0x450
		if(__NFUN_119__(DesiredPawnClass, none))
		{
			NewPlayer.PawnClass = DesiredPawnClass;
		}
	}
	// End:0x47E
	if(__NFUN_129__(ChangeTeam(NewPlayer, int(InTeam), false)))
	{
		Error = GameMessageClass.default.FailedTeamMessage;
		return none;
	}
	NewPlayer.PlayerReplicationInfo.PlayerID = __NFUN_165__(CurrentID);
	NewPlayer.ReceivedSecretChecksum = __NFUN_129__(__NFUN_124__(InChecksum, "NoChecksum"));
	__NFUN_165__(NumPlayers);
	// End:0x517
	if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
	{
		BroadcastLocalizedMessage(GameMessageClass, 1, NewPlayer.PlayerReplicationInfo);
	}
	// End:0x536
	if(bDelayedStart)
	{
		NewPlayer.__NFUN_113__('PlayerWaiting');
		return NewPlayer;
	}
	// End:0x625
	foreach __NFUN_313__(Class'Engine.Pawn', TestPawn)
	{
		// End:0x624
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(TestPawn, none), __NFUN_119__(PlayerController(TestPawn.Controller), none)), __NFUN_114__(PlayerController(TestPawn.Controller).Player, none)), __NFUN_151__(TestPawn.Health, 0)), __NFUN_124__(TestPawn.OwnerName, InName)))
		{
			NewPlayer.__NFUN_279__();
			TestPawn.__NFUN_299__(TestPawn.Controller.Rotation);
			TestPawn.bInitializeAnimation = false;
			TestPawn.PlayWaiting();			
			return PlayerController(TestPawn.Controller);
		}		
	}	
	return NewPlayer;
	return;
}
