Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Dude.Living.DoJump'
simulated function DoJump()
{
	local bool bUpdating;

	oldphys = Physics;
	super(P2Pawn).DoJump(bUpdating);
	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(oldphys), int(1)), __NFUN_154__(int(Physics), int(2))), __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		// End:0x93
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			userad = 100.0000000;			
		}
		else
		{
			userad = 20.0000000;
		}
		__NFUN_264__(FootstepSounds[__NFUN_167__(5)], 3, 0.6000000,, userad);
	}
	return;
}
