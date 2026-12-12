Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.FleeFromDanger.DoAttackerCheck'
function DoAttackerCheck()
{
	local @NULL HitLocation;

	HitActor = __NFUN_277__(HitLocation, HitNormal, DangerPos, MyPawn.Location, true);
	// End:0x5C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, Attacker)), __NFUN_119__(HitActor, InterestPawn)))
	{
		bStopRunning = true;
	}
	// End:0x9F
	if(bStopRunning)
	{
		// End:0x7B
		if(__NFUN_119__(Attacker, none))
		{
			InterestPawn = Attacker;
		}
		// End:0x94
		if(__NFUN_119__(InterestPawn, none))
		{
			GotoStateSave('WatchThreateningPawn');			
		}
		else
		{
			GotoStateSave('WatchForViolence');
		}
	}
	return;
}
