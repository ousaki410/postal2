Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.BumpOpenTimed.Bump'
function Bump()
{
	local @NULL Other;

	// End:0x24
	if(__NFUN_130__(__NFUN_155__(int(BumpType), int(2)), __NFUN_114__(Pawn(Other), none)))
	{
		return;
	}
	// End:0x51
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(0)), __NFUN_129__(Pawn(Other).IsPlayerPawn())))
	{
		return;
	}
	// End:0x7C
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), __NFUN_176__(Other.Mass, float(10))))
	{
		return;
	}
	global.Bump(Other);
	SavedTrigger = none;
	Instigator = Pawn(Other);
	Instigator.Controller.WaitForMover(self);
	__NFUN_113__('BumpOpenTimed', 'Open');
	return;
}
