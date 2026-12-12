Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchGuyWithCowhead.CheckInterest'
function CheckInterest()
{
	// End:0x170
	if(__NFUN_119__(CowHeadBaseWeapon(InterestPawn.Weapon), none))
	{
		// End:0x50
		if(InterestPawn.Weapon.IsFiring())
		{
			SetAttacker(InterestPawn);
			GotoStateSave(GetAggressiveState());
			return;			
		}
		else
		{
			// End:0xF0
			if(__NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location)), float(200)), WeaponPointedDirectlyAtUs(InterestPawn, MyPawn)))
			{
				// End:0xED
				if(__NFUN_154__(StateCount, 0))
				{
					MyPawn.SetMood(4, 1.0000000);
					PrintDialogue("Gross!");
					SayTime = Say(MyPawn.myDialog.lSomethingIsGross, bImportantDialog);
					__NFUN_165__(StateCount);
				}				
			}
			else
			{
				StateCount = 0;
				// End:0x16D
				if(__NFUN_129__(CanSeePawn(MyPawn, InterestPawn)))
				{
					// End:0x160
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
		// End:0x198
		if(__NFUN_177__(__NFUN_195__(), __NFUN_172__(MyPawn.Curiosity, float(2))))
		{
			GotoStateSave('Thinking');
			return;
		}
	}
	return;
}
