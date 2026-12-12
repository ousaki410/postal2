Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DetectAttacker'
function DetectAttacker()
{
	local @NULL checkpawn;

	// End:0x1D1
	if(__NFUN_129__(CanSeePawn(MyPawn, checkpawn, -0.3000000)))
	{
		endrad = EndRadius;
		// End:0x3E
		if(__NFUN_176__(endrad, float(70)))
		{
			endrad = 70.0000000;
		}
		// End:0x82
		if(__NFUN_130__(__NFUN_177__(__NFUN_225__(__NFUN_216__(MyPawn.Location, LastAttackerPos)), endrad), __NFUN_129__(AlreadyThere)))
		{
			endrad = 50.0000000;
			bRunToLastPoint = true;			
		}
		else
		{
			// End:0xCF
			if(__NFUN_177__(AttackerLastTime, __NFUN_175__(Level.TimeSeconds, __NFUN_174__(2.5000000, __NFUN_171__(MyPawn.Psychic, 5.0000000)))))
			{
				SaveAttackerData(checkpawn, true);
				bRunToLastPoint = true;				
			}
			else
			{
				// End:0x12B
				if(checkpawn.MakingMovingNoises())
				{
					// End:0x12B
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, checkpawn.Location)), float(2000)))
					{
						endrad = 50.0000000;
						SaveAttackerData(checkpawn);
						bRunToLastPoint = true;
					}
				}
			}
		}
		// End:0x1C6
		if(__NFUN_130__(bRunToLastPoint, __NFUN_218__(LastAttackerPos, vect(0.0000000, 0.0000000, 0.0000000))))
		{
			SetEndPoint(LastAttackerPos, endrad);
			// End:0x170
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('ShootAtAttacker');
			SetAttacker(checkpawn, true);
			bStraightPath = UseStraightPath();
			// End:0x1B1
			if(__NFUN_254__(RunState, 'None'))
			{
				GotoStateSave('RunToAttacker');				
			}
			else
			{
				GotoStateSave(RunState);
			}
			StateChange = 1;
			return;
		}
		LostHim = 1;		
	}
	else
	{
		SaveAttackerData(checkpawn);
	}
	return;
}
