Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LiftCenter.SpecialHandling'
function SpecialHandling()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(MyLift, none))
	{
		return self;
	}
	// End:0x4B
	if(__NFUN_129__(MyLift.__NFUN_281__('StandOpenTimed')))
	{
		// End:0x48
		if(__NFUN_130__(MyLift.bClosed, __NFUN_119__(RecommendedTrigger, none)))
		{
			return RecommendedTrigger;
		}		
	}
	else
	{
		// End:0x7C
		if(__NFUN_130__(__NFUN_154__(int(MyLift.BumpType), int(0)), __NFUN_129__(Other.IsPlayerPawn())))
		{
			return none;
		}
	}
	return self;
	return;
}
