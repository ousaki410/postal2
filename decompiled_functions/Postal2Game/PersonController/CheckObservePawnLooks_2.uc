Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchThreateningPawn.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0xE7
	if(__NFUN_130__(__NFUN_129__(MyPawn.bHasViolentWeapon), CanSeePawn(MyPawn, LookAtMe)))
	{
		// End:0xCA
		if(__NFUN_114__(LookAtMe, InterestPawn))
		{
			usedist = __NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location));
			// End:0xC7
			if(__NFUN_176__(__NFUN_172__(usedist, UseSafeRangeMin), 0.2000000))
			{
				// End:0x86
				if(__NFUN_177__(__NFUN_195__(), UseReactivity))
				{
					MakeMoreAlert();
				}
				SetAttacker(InterestPawn);
				DangerPos = InterestPawn.Location;
				// End:0xBC
				if(PickScreamingStill())
				{
					GotoStateSave('ScreamingStill');					
				}
				else
				{
					GotoStateSave('FleeFromAttacker');
				}
			}			
		}
		else
		{
			// End:0xE4
			if(__NFUN_119__(Attacker, LookAtMe))
			{
				ActOnPawnLooks(LookAtMe);
			}
		}		
	}
	else
	{
		ActOnPawnLooks(LookAtMe);
	}
	return;
}
