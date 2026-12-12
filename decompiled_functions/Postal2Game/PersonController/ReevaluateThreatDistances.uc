Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchThreateningPawn.ReevaluateThreatDistances'
function ReevaluateThreatDistances()
{
	local @NULL AimingGuy;

	// End:0x17C
	if(__NFUN_119__(AimingGuy, none))
	{
		Dir = __NFUN_216__(MyPawn.Location, AimingGuy.Location);
		Dir.Z = 0.0000000;
		CurrentDist = __NFUN_225__(Dir);
		// End:0x17C
		if(__NFUN_176__(CurrentDist, __NFUN_175__(UseSafeRangeMin, float(70))))
		{
			// End:0x73
			if(__NFUN_177__(__NFUN_195__(), UseReactivity))
			{
				MakeMoreAlert();
			}
			// End:0x139
			if(MyPawn.bHasViolentWeapon)
			{
				// End:0x136
				if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
				{
					checkpoint = __NFUN_215__(__NFUN_213__(UseSafeRangeMin, __NFUN_226__(__NFUN_216__(MyPawn.Location, InterestPawn.Location))), MyPawn.Location);
					GetMovePointOrHugWalls(checkpoint, MyPawn.Location, UseSafeRangeMin, true);
					SetNextState('WatchThreateningPawn');
					bStraightPath = UseStraightPath();
					SetEndPoint(checkpoint, 70.0000000);
					GotoStateSave('RunToTargetUrgent');
				}				
			}
			else
			{
				SetAttacker(AimingGuy);
				DangerPos = Attacker.Location;
				// End:0x16F
				if(PickScreamingStill())
				{
					GotoStateSave('ScreamingStill');					
				}
				else
				{
					GotoStateSave('FleeFromAttacker');
				}
			}
			return;
		}
	}
	return;
}
