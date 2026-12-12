Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ServerViewNextPlayer'
function ServerViewNextPlayer()
{
	local @NULL C;

	bRealSpec = PlayerReplicationInfo.bOnlySpectator;
	bWasSpec = __NFUN_130__(__NFUN_130__(__NFUN_129__(bBehindView), __NFUN_119__(ViewTarget, Pawn)), __NFUN_119__(ViewTarget, self));
	PlayerReplicationInfo.bOnlySpectator = true;
	C = Level.ControllerList;
	J0x68:

	// End:0x120 [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0x109
		if(__NFUN_130__(__NFUN_119__(C.Pawn, none), Level.Game.CanSpectate(self, true, C)))
		{
			// End:0xCA
			if(__NFUN_114__(pick, none))
			{
				pick = C.Pawn;
			}
			// End:0xED
			if(bFound)
			{
				pick = C.Pawn;
				// [Explicit Break]
				goto J0x120;				
			}
			else
			{
				bFound = __NFUN_114__(ViewTarget, C.Pawn);
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x68;
	}
	J0x120:

	SetViewTarget(pick);
	ClientSetViewTarget(pick);
	// End:0x157
	if(__NFUN_132__(__NFUN_114__(ViewTarget, self), bWasSpec))
	{
		bBehindView = false;		
	}
	else
	{
		bBehindView = true;
	}
	ClientSetBehindView(bBehindView);
	PlayerReplicationInfo.bOnlySpectator = bRealSpec;
	return;
}
