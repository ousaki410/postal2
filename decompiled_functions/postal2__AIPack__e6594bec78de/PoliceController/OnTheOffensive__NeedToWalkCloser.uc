Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OnTheOffensive.NeedToWalkCloser'
function NeedToWalkCloser()
{
	local float CheckDist;

	CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
	HitActor = MyPawn.__NFUN_277__(HitLocation, HitNormal, MyPawn.Location, Attacker.Location, true);
	// End:0x13C
	if(__NFUN_119__(HitActor, none))
	{
		bMoveCloser = true;
		usedist = 70.0000000;
		hitpawn = FPSPawn(HitActor);
		// End:0x128
		if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_119__(hitpawn, Attacker)))
		{
			GetSideOfHumanObstacle(hitpawn, Attacker, usepoint);
			// End:0x125
			if(MyPawn.bTeamLeader)
			{
				newcont = PoliceController(hitpawn.Controller);
				// End:0x125
				if(__NFUN_130__(__NFUN_119__(newcont, none), newcont.CanHelpOthers()))
				{
					DoLeaderSwap(MyPawn, P2Pawn(hitpawn));
					bLeaderSwap = true;
				}
			}			
		}
		else
		{
			bHiding = true;
			ReportAsWanted(Attacker, true);
		}
	}
	// End:0x1E3
	if(__NFUN_132__(__NFUN_179__(CurrentDist, __NFUN_174__(CheckDist, Attacker.CollisionRadius)), bHiding))
	{
		bMoveCloser = true;
		usedist = CheckDist;
		// End:0x1D8
		if(__NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(LastAttackerPos, MyPawn.Location)), CheckDist), __NFUN_119__(MyPawn.MyLeader, none)))
		{
			bGotoLeader = true;
			usepoint = MyPawn.MyLeader.Location;			
		}
		else
		{
			usepoint = LastAttackerPos;
		}
	}
	// End:0x269
	if(bMoveCloser)
	{
		// End:0x218
		if(bLeaderSwap)
		{
			SetNextState('BackupLeader');
			newcont.GotoStateSave(GetAggressiveState());			
		}
		else
		{
			// End:0x230
			if(bGotoLeader)
			{
				SetNextState(GetAggressiveState());				
			}
			else
			{
				SetNextState(GetAggressiveState(), 'LookForAttacker');
			}
		}
		SetEndPoint(usepoint, usedist);
		GotoStateSave('RunToArrestee');
		StateChange = 1;
		return;		
	}
	else
	{
		CheckWipeFace();
	}
	return;
}
