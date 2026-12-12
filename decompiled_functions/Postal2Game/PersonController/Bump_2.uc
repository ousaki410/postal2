Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkInQ.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x12B
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_151__(FPSPawn(Other).Health, 0)), __NFUN_119__(Other, InterestPawn)))
	{
		BeforeMe = P2Pawn(Other);
		v1 = __NFUN_216__(CurrentInterestPoint.Location, MyPawn.Location);
		v2 = __NFUN_216__(Other.Location, MyPawn.Location);
		// End:0x12B
		if(__NFUN_130__(__NFUN_119__(BeforeMe, none), __NFUN_177__(__NFUN_219__(v1, v2), float(0))))
		{
			CheckForLineCutter(BeforeMe, StateCount, Cutter);
			// End:0x12B
			if(__NFUN_154__(int(Cutter), 1))
			{
				MyPawn.SetMood(4, 1.0000000);
				InterestPawn = BeforeMe;
				// End:0x110
				if(__NFUN_255__(MyNextState, 'WaitInQ'))
				{
					NextStateAfterGoal();					
				}
				else
				{
					MyPawn.StopAcc();
					__NFUN_113__('WaitInQ', 'PissedAtCutter');
				}
			}
		}
	}
	super(LegMotionToTarget).Bump(Other);
	return;
}
