Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchFireFromSafeRange.WatchInterestFire'
function WatchInterestFire()
{
	local int ReturnValue;

	// End:0x0D
	if(__NFUN_114__(InterestActor, none))
	{
		return 0;
	}
	NewFire = CheckForFire(MyPawn.Location, InterestActor.Location);
	// End:0x64
	if(__NFUN_114__(NewFire, none))
	{
		// End:0x61
		if(__NFUN_178__(InterestActor.LifeSpan, 1.0000000))
		{
			InterestActor = none;
			return 0;
		}		
	}
	else
	{
		// End:0x9E
		if(__NFUN_119__(NewFire, InterestActor))
		{
			InterestActor = NewFire;
			SetupWatchFire(DoRun);
			// End:0x9B
			if(__NFUN_154__(int(DoRun), 1))
			{
				return 1;				
			}
			else
			{
				return 2;
			}
		}
	}
	return 3;
	return;
}
