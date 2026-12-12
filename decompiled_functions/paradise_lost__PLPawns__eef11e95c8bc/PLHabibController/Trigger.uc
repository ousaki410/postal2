Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLHabibController.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x26
	if(MyPawn.__NFUN_303__('AuthorityFigure'))
	{
		PoliceTrigger(Other, EventInstigator);
		return;
	}
	MyPawn.bIgnoresSenses = false;
	MyPawn.bIgnoresHearing = false;
	// End:0x87
	if(MyPawn.bHasViolentWeapon)
	{
		// End:0x84
		if(__NFUN_129__(MyPawn.bNoTriggerAttackPlayer))
		{
			SetToAttackPlayer(FPSPawn(Other));
			GotoNextState();
		}		
	}
	else
	{
		SetAttacker(FPSPawn(EventInstigator));
		// End:0xB7
		if(__NFUN_119__(FPSPawn(EventInstigator), none))
		{
			InterestPawn = FPSPawn(EventInstigator);
		}
		DangerPos = Location;
		UseSafeRangeMin = 32000.0000000;
		GotoStateSave('FleeFromDanger');
	}
	return;
}
