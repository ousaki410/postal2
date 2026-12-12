Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchGuyWithGasCan.CheckInterest'
function CheckInterest()
{
	// End:0x133
	if(__NFUN_119__(GasCanWeapon(InterestPawn.Weapon), none))
	{
		// End:0x4F
		if(InterestPawn.Weapon.IsFiring())
		{
			SetAttacker(InterestPawn);
			GotoStateSave('HandleGuyWithGasCan');
			return;			
		}
		else
		{
			// End:0xBA
			if(__NFUN_177__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location)), CurrentFloat))
			{
				SetEndGoal(InterestPawn, CurrentFloat);
				SetNextState(__NFUN_284__());
				bStraightPath = UseStraightPath();
				SaveAttackerData(InterestPawn);
				GotoStateSave('WalkToInterestPawn');
				return;				
			}
			else
			{
				// End:0x130
				if(__NFUN_129__(CanSeePawn(MyPawn, InterestPawn)))
				{
					// End:0x123
					if(__NFUN_176__(__NFUN_195__(), MyPawn.Curiosity))
					{
						SetEndGoal(InterestPawn, 70.0000000);
						SetNextState(__NFUN_284__());
						bStraightPath = UseStraightPath();
						SaveAttackerData(InterestPawn);
						GotoStateSave('WalkToInterestPawn');						
					}
					else
					{
						GotoStateSave('Thinking');
					}
					return;
				}
			}
		}		
	}
	else
	{
		// End:0x15B
		if(__NFUN_177__(__NFUN_195__(), __NFUN_172__(MyPawn.Curiosity, float(2))))
		{
			GotoStateSave('Thinking');
			return;
		}
	}
	return;
}
