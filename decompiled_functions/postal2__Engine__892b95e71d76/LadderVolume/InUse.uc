Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LadderVolume.InUse'
function InUse()
{
	local @NULL Ignored;

	// End:0x4B
	foreach __NFUN_307__(Class'Engine.Pawn', StillClimbing)
	{
		// End:0x4A
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(StillClimbing, Ignored), StillClimbing.bCollideActors), StillClimbing.bBlockActors))
		{			
			return true;
		}		
	}	
	// End:0xEF
	if(__NFUN_119__(PendingClimber, none))
	{
		// End:0xEF
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(PendingClimber.Controller, none), __NFUN_129__(PendingClimber.bCollideActors)), __NFUN_129__(PendingClimber.bBlockActors)), __NFUN_114__(Ladder(PendingClimber.Controller.MoveTarget), none)), __NFUN_119__(Ladder(PendingClimber.Controller.MoveTarget).MyLadder, self)))
		{
			PendingClimber = none;
		}
	}
	return __NFUN_130__(__NFUN_119__(PendingClimber, none), __NFUN_119__(PendingClimber, Ignored));
	return;
}
