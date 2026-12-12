Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.LegMotionToTarget.HitPathGoal'
event HitPathGoal()
{
	local @NULL Goal;

	__NFUN_299__(Pawn.Rotation);
	UpGoalCost(PathNode(Goal));
	// End:0x7F
	if(__NFUN_119__(EndGoal, none))
	{
		// End:0x71
		if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Goal, EndGoal), __NFUN_114__(Goal, ApproxGoal)), __NFUN_129__(bMovePointValid)))
		{
			ClearGoals();
			EndGoal = none;
			bfinaltarget = true;			
		}
		else
		{
			SetActorTarget(EndGoal);
		}		
	}
	else
	{
		// End:0xBB
		if(__NFUN_130__(__NFUN_132__(__NFUN_217__(Dest, endpoint), __NFUN_114__(Goal, ApproxGoal)), bMovePointValid))
		{
			ClearGoals();
			bfinaltarget = true;			
		}
		else
		{
			// End:0xD8
			if(__NFUN_218__(endpoint, zerovec))
			{
				SetActorTargetPoint(endpoint);				
			}
			else
			{
				NextStateAfterGoal();
			}
		}
	}
	// End:0xF0
	if(bfinaltarget)
	{
		NextStateAfterGoal();		
	}
	else
	{
		IntermediateGoalReached();
	}
	return;
}
