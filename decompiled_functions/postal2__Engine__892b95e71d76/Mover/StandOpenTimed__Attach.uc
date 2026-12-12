Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.StandOpenTimed.Attach'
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
	// End:0x82
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), __NFUN_176__(Other.Mass, float(10))))
	{
		return;
	}
	SavedTrigger = none;
	__NFUN_113__('StandOpenTimed', 'Open');
	return;
}
