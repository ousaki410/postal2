Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchThreateningPawn.CheckForInLineOfFire'
function CheckForInLineOfFire()
{
	local @NULL AimingGuy;

	// End:0x24
	if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		return;
	}
	// End:0x67
	if(__NFUN_130__(__NFUN_119__(AimingGuy.Weapon, none), __NFUN_152__(int(P2Weapon(AimingGuy.Weapon).ViolenceRank), 0)))
	{
		__NFUN_165__(StateCount);
		return;
	}
	// End:0x94
	if(__NFUN_129__(__NFUN_548__(MyPawn.Location, AimingGuy.Location)))
	{
		__NFUN_165__(StateCount);
		return;
	}
	StateCount = 0;
	// End:0x194
	if(__NFUN_130__(CloseEnoughToMakeOutDangerousWeapon(AimingGuy, MyPawn), WeaponPointedDirectlyAtUs(AimingGuy, MyPawn)))
	{
		// End:0x194
		if(__NFUN_129__(MyPawn.bHasViolentWeapon))
		{
			__NFUN_184__(UseReactivity, __NFUN_172__(__NFUN_174__(UseReactivity, 1.0000000), float(2)));
			// End:0x194
			if(__NFUN_178__(__NFUN_195__(), UseReactivity))
			{
				// End:0x12F
				if(__NFUN_178__(__NFUN_195__(), UsePatience))
				{
					__NFUN_182__(UseSafeRangeMin, 1.1000000);
					InterestPawn = AimingGuy;
					GotoStateSave('ShyToSafeDistance');
					return;					
				}
				else
				{
					InterestPawn = AimingGuy;
					SetAttacker(AimingGuy);
					DangerPos = InterestPawn.Location;
					__NFUN_182__(UseSafeRangeMin, 1.1000000);
					// End:0x17C
					if(PickScreamingStill())
					{
						GotoStateSave('ScreamingStill');						
					}
					else
					{
						GotoStateSave('FleeFromAttacker');
					}
					return;
				}
				MakeLessPatient(0.0500000);
			}
		}
	}
	return;
	return;
}
