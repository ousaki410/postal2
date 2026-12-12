Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LadderVolume.PhysicsChangedFor'
simulated event PhysicsChangedFor()
{
	local @NULL Other;

	// End:0x77
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(Other.Physics), int(2)), __NFUN_154__(int(Other.Physics), int(11))), Other.bDeleteMe), __NFUN_114__(Pawn(Other), none)), __NFUN_114__(Pawn(Other).Controller, none)))
	{
		return;
	}
	__NFUN_278__(Class'Engine.PotentialClimbWatcher', Other);
	return;
}
