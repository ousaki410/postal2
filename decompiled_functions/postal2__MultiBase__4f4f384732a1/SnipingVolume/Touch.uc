Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SnipingVolume.Touch'
event Touch()
{
	local @NULL Other;

	P = Pawn(Other);
	// End:0x33
	if(__NFUN_132__(__NFUN_114__(P, none), __NFUN_129__(P.IsPlayerPawn())))
	{
		return;
	}
	i = 0;
	J0x3A:

	// End:0xAE [Loop If]
	if(__NFUN_150__(i, 16))
	{
		// End:0x5D
		if(__NFUN_114__(SnipingPoints[i], none))
		{
			// [Explicit Break]
			goto J0xAE;
			// [Explicit Continue]
			goto J0xA4;
		}
		// End:0xA4
		if(__NFUN_119__(Bot(SnipingPoints[i].CurrentUser), none))
		{
			Bot(SnipingPoints[i].CurrentUser).SetEnemy(P);
		}
		J0xA4:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3A;
	}
	J0xAE:

	return;
}
