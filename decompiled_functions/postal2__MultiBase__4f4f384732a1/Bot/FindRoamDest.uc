Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FindRoamDest'
function FindRoamDest()
{
	local bool ReturnValue;

	GoalString = __NFUN_112__("Find roam dest ", string(Level.TimeSeconds));
	// End:0x105
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(RouteGoal, none), __NFUN_114__(Pawn.Anchor, RouteGoal)), Pawn.ReachedDestination(RouteGoal)))
	{
		Squad.SetFreelanceScriptFor(self);
		// End:0xA1
		if(__NFUN_119__(GoalScript, none))
		{
			RouteGoal = GoalScript.GetMoveTarget();
			BestPath = none;			
		}
		else
		{
			RouteGoal = __NFUN_525__();
			BestPath = RouteCache[0];
		}
		// End:0x105
		if(__NFUN_114__(RouteGoal, none))
		{
			// End:0x103
			if(__NFUN_130__(bSoaking, __NFUN_155__(int(Physics), int(2))))
			{
				SoakStop("COULDN'T FIND ROAM DESTINATION");
			}
			return false;
		}
	}
	// End:0x11F
	if(__NFUN_114__(BestPath, none))
	{
		BestPath = __NFUN_517__(RouteGoal, true);
	}
	// End:0x13D
	if(__NFUN_119__(BestPath, none))
	{
		MoveTarget = BestPath;
		SetAttractionState();
		return true;
	}
	// End:0x184
	if(__NFUN_130__(bSoaking, __NFUN_155__(int(Physics), int(2))))
	{
		SoakStop(__NFUN_112__("COULDN'T FIND ROAM PATH TO ", string(RouteGoal)));
	}
	RouteGoal = none;
	FreeScript();
	GoalString = "Off navigation network - wandering";
	// End:0x1C9
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		return false;
	}
	Num = __NFUN_167__(6);
	// End:0x244
	foreach __NFUN_310__(Class'Engine.NavigationPoint', N, 1000.0000000)
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, N.Location, Pawn.Location, false);
		// End:0x243
		if(__NFUN_114__(HitActor, none))
		{
			MoveTarget = N;
			__NFUN_166__(Num);
			// End:0x243
			if(__NFUN_150__(Num, 0))
			{
				// End:0x244
				break;
			}
		}		
	}	
	SetAttractionState();
	return true;
	return;
}
