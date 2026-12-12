Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.HandleFireInWay'
function HandleFireInWay()
{
	local @NULL ThisFire;

	InterestActor = ThisFire;
	// End:0x38
	if(__NFUN_130__(__NFUN_119__(Attacker, none), MyPawn.bHasViolentWeapon))
	{
		GotoStateSave('ShootAttackerBehindFire');		
	}
	else
	{
		// End:0xC6
		if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
		{
			SetupWatchFire(DoRun);
			__NFUN_113__('None');
			// End:0x97
			if(__NFUN_154__(int(DoRun), 1))
			{
				SetNextState('WatchFireFromSafeRange', 'LookAtFire');
				GotoStateSave('RunToFireSafeRange');				
			}
			else
			{
				// End:0xC6
				if(__NFUN_114__(MyPawn.MyBodyFire, none))
				{
					SetNextState('WatchFireFromSafeRange', 'LookAtFire');
					GotoStateSave('WalkToFireSafeRange');
				}
			}
		}
	}
	return;
}
