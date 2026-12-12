Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Door.SpecialHandling'
function SpecialHandling()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(MyDoor, none))
	{
		return self;
	}
	// End:0x3E
	if(__NFUN_130__(__NFUN_154__(int(MyDoor.BumpType), int(0)), __NFUN_129__(Other.IsPlayerPawn())))
	{
		return none;
	}
	// End:0x79
	if(__NFUN_242__(bInitiallyClosed, __NFUN_132__(__NFUN_132__(bDoorOpen, MyDoor.bOpening), MyDoor.bDelaying)))
	{
		return self;
	}
	// End:0x8A
	if(__NFUN_119__(RecommendedTrigger, none))
	{
		return RecommendedTrigger;
	}
	return self;
	return;
}
