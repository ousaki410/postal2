Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.StandOpenTimed.Attach'
function Attach()
{
	local @NULL Other;

	P = Pawn(Other);
	// End:0x2F
	if(__NFUN_130__(__NFUN_155__(int(BumpType), int(2)), __NFUN_114__(P, none)))
	{
		return;
	}
	// End:0x57
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(0)), __NFUN_129__(P.IsPlayerPawn())))
	{
		return;
	}
	// End:0x8F
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), __NFUN_130__(__NFUN_119__(Other, none), __NFUN_176__(Other.Mass, float(10)))))
	{
		return;
	}
	// End:0xCD
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_242__(PickMoverPathAndCheckLock(Other, Other.Location, Vector(Other.Rotation)), false)))
	{
		return;
	}
	SavedTrigger = none;
	__NFUN_113__('StandOpenTimed', 'Open');
	return;
}
