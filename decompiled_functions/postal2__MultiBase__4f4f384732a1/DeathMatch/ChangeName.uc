Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.ChangeName'
function ChangeName()
{
	local @NULL Other;

	// End:0x0E
	if(__NFUN_122__(S, ""))
	{
		return;
	}
	// End:0x31
	if(__NFUN_124__(Other.PlayerReplicationInfo.PlayerName, S))
	{
		return;
	}
	S = __NFUN_128__(S, 20);
	ReplaceText(S, " ", "_");
	aPlayer = Level.ControllerList;
	J0x65:

	// End:0x113 [Loop If]
	if(__NFUN_119__(aPlayer, none))
	{
		// End:0xFC
		if(__NFUN_130__(aPlayer.bIsPlayer, __NFUN_124__(aPlayer.PlayerReplicationInfo.PlayerName, S)))
		{
			// End:0xD9
			if(Other.__NFUN_303__('PlayerController'))
			{
				PlayerController(Other).ReceiveLocalizedMessage(GameMessageClass, 8);
				return;				
			}
			else
			{
				S = __NFUN_112__(__NFUN_112__(S, "_"), string(NameNumber));
				__NFUN_165__(NameNumber);
				// [Explicit Break]
				goto J0x113;
			}
		}
		aPlayer = aPlayer.nextController;
		// [Loop Continue]
		goto J0x65;
	}
	J0x113:

	// End:0x141
	if(bNameChange)
	{
		GameEvent("NameChange", S, Other.PlayerReplicationInfo);
	}
	Other.PlayerReplicationInfo.SetPlayerName(S);
	// End:0x1F6
	if(bNameChange)
	{
		C = Level.ControllerList;
		J0x17B:

		// End:0x1F6 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0x1DF
			if(__NFUN_130__(__NFUN_119__(PlayerController(C), none), __NFUN_119__(Viewport(PlayerController(C).Player), none)))
			{
				PlayerController(C).ReceiveLocalizedMessage(Class'Engine.GameMessage', 2, Other.PlayerReplicationInfo);
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x17B;
		}
	}
	return;
}
