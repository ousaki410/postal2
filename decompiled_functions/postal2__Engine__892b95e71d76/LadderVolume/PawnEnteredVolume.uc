Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LadderVolume.PawnEnteredVolume'
simulated event PawnEnteredVolume()
{
	local @NULL P;

	super.PawnEnteredVolume(P);
	// End:0x21
	if(__NFUN_129__(P.CanGrabLadder()))
	{
		return;
	}
	PawnRot = P.Rotation;
	PawnRot.Pitch = 0;
	// End:0xAB
	if(__NFUN_132__(__NFUN_177__(__NFUN_219__(Vector(PawnRot), LookDir), 0.9000000), __NFUN_130__(__NFUN_119__(AIController(P.Controller), none), __NFUN_119__(Ladder(P.Controller.MoveTarget), none))))
	{
		P.ClimbLadder(self);		
	}
	else
	{
		// End:0xE2
		if(__NFUN_130__(__NFUN_129__(P.bDeleteMe), __NFUN_119__(P.Controller, none)))
		{
			__NFUN_278__(Class'Engine.PotentialClimbWatcher', P);
		}
	}
	return;
}
