Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.BumpToggle.Bump'
function Bump()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_129__(bClosed))
	{
		return;
	}
	// End:0x3E
	if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(BumpType), int(2)), __NFUN_114__(Pawn(Other), none)), __NFUN_119__(Other, none)))
	{
		return;
	}
	// End:0x78
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(BumpType), int(0)), __NFUN_119__(Other, none)), __NFUN_129__(Pawn(Other).IsPlayerPawn())))
	{
		return;
	}
	// End:0xB0
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), __NFUN_130__(__NFUN_119__(Other, none), __NFUN_176__(Other.Mass, float(10)))))
	{
		return;
	}
	// End:0xEE
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_242__(PickMoverPathAndCheckLock(Other, Other.Location, Vector(Other.Rotation)), false)))
	{
		return;
	}
	// End:0x113
	if(__NFUN_119__(Other, none))
	{
		CheckForPlayer(Pawn(Other).IsPlayerPawn());
	}
	global.Bump(Other);
	SavedTrigger = Other;
	Instigator = Pawn(Other);
	// End:0x15D
	if(__NFUN_119__(Instigator, none))
	{
		Instigator.Controller.WaitForMover(self);
	}
	// End:0x173
	if(bOpen)
	{
		__NFUN_113__(__NFUN_284__(), 'Close');		
	}
	else
	{
		// End:0x186
		if(bClosed)
		{
			__NFUN_113__(__NFUN_284__(), 'Open');
		}
	}
	return;
}
