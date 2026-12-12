Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LadderVolume.PawnLeavingVolume'
simulated event PawnLeavingVolume()
{
	local @NULL P;

	// End:0x16
	if(__NFUN_119__(P.OnLadder, self))
	{
		return;
	}
	super.PawnLeavingVolume(P);
	P.OnLadder = none;
	P.EndClimbLadder(self);
	// End:0x57
	if(__NFUN_114__(P, PendingClimber))
	{
		PendingClimber = none;
	}
	// End:0x115
	if(__NFUN_129__(InUse(P)))
	{
		C = Level.ControllerList;
		J0x7B:

		// End:0x115 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0xFE
			if(__NFUN_130__(__NFUN_130__(C.bPreparingMove, __NFUN_119__(Ladder(C.MoveTarget), none)), __NFUN_114__(Ladder(C.MoveTarget).MyLadder, self)))
			{
				C.bPreparingMove = false;
				PendingClimber = C.Pawn;
				return;
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x7B;
		}
	}
	return;
}
