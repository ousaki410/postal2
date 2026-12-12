Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.FindPathToObjective'
function FindPathToObjective()
{
	local @NULL B;

	// End:0x45
	if(__NFUN_114__(o, none))
	{
		o = SquadObjective;
		// End:0x45
		if(__NFUN_114__(o, none))
		{
			B.GoalString = "No SquadObjective";
			return false;
		}
	}
	// End:0x8F
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(o, SquadObjective), __NFUN_114__(AlternatePath, none)), SquadObjective.BotNearObjective(B)))
	{
		return B.SetRouteToGoal(o);
	}
	B.MoveTarget = none;
	// End:0xFC
	if(B.__NFUN_520__(o))
	{
		B.GoalString = __NFUN_112__("almost at ", string(o));
		B.MoveTarget = o;
		B.SetAttractionState();
		return true;
	}
	// End:0x127
	if(__NFUN_132__(__NFUN_114__(AlternatePath, none), __NFUN_119__(AlternatePath.AssociatedObjective, o)))
	{
		SetAlternatePath();
	}
	// End:0x155
	if(__NFUN_114__(AlternatePath, none))
	{
		B.MoveTarget = B.__NFUN_517__(o);		
	}
	else
	{
		// End:0x33E
		if(__NFUN_132__(B.bReachedGatherPoint, B.Pawn.ReachedDestination(AlternatePath)))
		{
			B.GoalString = __NFUN_112__(__NFUN_112__(__NFUN_112__("Find path to ", string(o)), " now near "), string(AlternatePath));
			B.MoveTarget = AlternatePath;
			B.bReachedGatherPoint = true;
			S = SquadMembers;
			J0x1F7:

			// End:0x24B [Loop If]
			if(__NFUN_119__(S, none))
			{
				// End:0x234
				if(__NFUN_130__(__NFUN_119__(S.Pawn, none), S.bReachedGatherPoint))
				{
					__NFUN_184__(N, float(1));
				}
				S = S.NextSquadMember;
				// [Loop Continue]
				goto J0x1F7;
			}
			// End:0x307
			if(__NFUN_177__(__NFUN_172__(N, float(Size)), GatherThreshold))
			{
				S = SquadMembers;
				J0x26E:

				// End:0x2A1 [Loop If]
				if(__NFUN_119__(S, none))
				{
					S.bReachedGatherPoint = false;
					S = S.NextSquadMember;
					// [Loop Continue]
					goto J0x26E;
				}
				AlternatePath = AlternatePath.FindNextPath();
				// End:0x2E4
				if(__NFUN_114__(AlternatePath, none))
				{
					B.MoveTarget = B.__NFUN_517__(o);					
				}
				else
				{
					B.MoveTarget = B.__NFUN_517__(AlternatePath);
				}				
			}
			else
			{
				B.GoalString = "Waiting for Squad";
				B.WanderOrCamp(true);
				return true;
			}			
		}
		else
		{
			B.GoalString = __NFUN_112__(__NFUN_112__(__NFUN_112__("Find path to ", string(o)), " through "), string(AlternatePath));
			B.MoveTarget = B.__NFUN_517__(AlternatePath);
			// End:0x476
			if(__NFUN_114__(B.MoveTarget, none))
			{
				B.GoalString = __NFUN_112__(__NFUN_112__("Find path to ", string(o)), " no path to alternate path");
				// End:0x456
				if(__NFUN_130__(B.bSoaking, __NFUN_155__(int(Physics), int(2))))
				{
					B.SoakStop(__NFUN_112__("COULDN'T FIND PATH TO ALTERNATEPATH ", string(AlternatePath)));
				}
				B.MoveTarget = B.__NFUN_517__(o);
			}
		}
	}
	// End:0x510
	if(__NFUN_114__(B.MoveTarget, none))
	{
		// End:0x4E8
		if(__NFUN_130__(B.bSoaking, __NFUN_155__(int(Physics), int(2))))
		{
			B.SoakStop(__NFUN_112__("COULDN'T FIND PATH TO OBJECTIVE ", string(o)));
		}
		B.GoalString = __NFUN_112__("No path to ", string(o));		
	}
	else
	{
		B.SetAttractionState();
	}
	return __NFUN_119__(B.MoveTarget, none);
	return;
}
