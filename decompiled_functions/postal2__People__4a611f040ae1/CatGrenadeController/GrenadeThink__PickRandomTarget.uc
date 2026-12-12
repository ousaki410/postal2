Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadeController.GrenadeThink.PickRandomTarget'
function PickRandomTarget()
{
	local bool ReturnValue;

	keepdist = 2400.0000000;
	// End:0xDD
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, 2400.0000000, MyPawn.Location)
	{
		// End:0xDC
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(CatPawn(CheckP), none), __NFUN_119__(OldAttachPawn, CheckP)), __NFUN_151__(CheckP.Health, 0)), __NFUN_130__(__NFUN_129__(MyPawn.bPlayerIsFriend), __NFUN_129__(CheckP.IsPlayerPawn()))))
		{
			CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, MyPawn.Location));
			// End:0xDC
			if(__NFUN_176__(CheckDist, keepdist))
			{
				keepdist = CheckDist;
				keepp = CheckP;
			}
		}		
	}	
	// End:0x109
	if(__NFUN_119__(keepp, none))
	{
		MyPawn.__NFUN_3970__(2);
		SetEndGoal(keepp, 5.0000000);
		return true;
	}
	return false;
	return;
}
