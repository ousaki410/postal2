Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetHitByDeadThing'
function GetHitByDeadThing()
{
	local @NULL DeadThing;

	// End:0x178
	if(__NFUN_114__(Attacker, none))
	{
		// End:0x138
		if(__NFUN_132__(__NFUN_130__(__NFUN_114__(KickerPawn, none), CanSeePoint(MyPawn, DeadThing.Location, 0.1000000)), __NFUN_130__(__NFUN_119__(KickerPawn, none), CanSeePawn(MyPawn, KickerPawn, 0.1000000))))
		{
			DeadThing.Instigator = none;
			// End:0x109
			if(__NFUN_129__(MyPawn.bHasViolentWeapon))
			{
				// End:0x9A
				if(__NFUN_119__(KickerPawn, none))
				{
					SetAttacker(KickerPawn);
				}
				DangerPos = DeadThing.Location;
				UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
				// End:0xFB
				if(__NFUN_119__(Attacker, none))
				{
					GotoStateSave('FleeFromAttacker');					
				}
				else
				{
					GotoStateSave('FleeFromDanger');
				}				
			}
			else
			{
				InterestPawn = KickerPawn;
				Focus = DeadThing;
				InterestActor = DeadThing;
				GotoStateSave('KickHeadBack');
			}			
		}
		else
		{
			DeadThing.Instigator = none;
			// End:0x161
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
