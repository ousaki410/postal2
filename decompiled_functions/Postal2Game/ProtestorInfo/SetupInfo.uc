Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.Init.SetupInfo'
function SetupInfo()
{
	local int i;

	FirstPoint = LoopPoint(FindByTag(FirstLoopPointTag));
	// End:0x12E
	foreach __NFUN_304__(Class'FPSGame.FPSPawn', checkpawn)
	{
		i = 0;
		J0x2D:

		// End:0x12D [Loop If]
		if(__NFUN_150__(i, PawnTagList.Length))
		{
			// End:0x123
			if(__NFUN_130__(__NFUN_130__(__NFUN_254__(checkpawn.Tag, PawnTagList[i]), __NFUN_151__(checkpawn.Health, 0)), __NFUN_132__(__NFUN_114__(PersonController(checkpawn.Controller), none), __NFUN_114__(PersonController(checkpawn.Controller).Attacker, none))))
			{
				checkpawn.MyLoopPoint = FirstPoint;
				checkpawn.MovementPct = MoveReductionPct;
				SetupPawnStates(checkpawn);
				PawnList.Insert(PawnList.Length, 1);
				PawnList[__NFUN_147__(PawnList.Length, 1)] = checkpawn;
				LambController(checkpawn.Controller).LinkToProtestInfo(self);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x2D;
		}		
	}	
	// End:0x192
	if(__NFUN_151__(PawnList.Length, 0))
	{
		checkpawn = PawnList[__NFUN_145__(PawnList.Length, 2)];
		newloc = checkpawn.Location;
		__NFUN_184__(newloc.X, checkpawn.CollisionRadius);
		__NFUN_267__(newloc);
		__NFUN_298__(checkpawn);		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
