Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.GetHitByDeadThing'
function GetHitByDeadThing()
{
	local @NULL DeadThing;

	// End:0x14C
	if(__NFUN_114__(Attacker, none))
	{
		// End:0x10C
		if(__NFUN_132__(__NFUN_130__(__NFUN_114__(KickerPawn, none), CanSeePoint(MyPawn, DeadThing.Location, 0.1000000)), __NFUN_130__(__NFUN_119__(KickerPawn, none), CanSeePawn(MyPawn, KickerPawn, 0.1000000))))
		{
			DeadThing.Instigator = none;
			// End:0xE8
			if(MyPawn.bHasViolentWeapon)
			{
				// End:0xC6
				if(__NFUN_119__(KickerPawn, none))
				{
					InterestPawn = KickerPawn;
					SetAttacker(InterestPawn);
					DangerPos = InterestPawn.Location;
					GotoStateSave(GetAggressiveState());					
				}
				else
				{
					DangerPos = DeadThing.Location;
					GotoStateSave('LookAroundDeadBody');
				}				
			}
			else
			{
				Focus = DeadThing;
				InterestActor = DeadThing;
				GotoStateSave('KickHeadBack');
			}			
		}
		else
		{
			DeadThing.Instigator = none;
			// End:0x135
			if(__NFUN_119__(KickerPawn, none))
			{
				UseInterest = KickerPawn;				
			}
			else
			{
				UseInterest = DeadThing;
			}
			InterestIsAnnoyingUs(UseInterest, true);
		}
	}
	return;
}
