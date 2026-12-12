Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShyToSafeDistance.HeadToNextTarget'
function HeadToNextTarget()
{
	Focus = InterestPawn;
	// End:0x31
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	// End:0x63
	if(__NFUN_132__(__NFUN_176__(__NFUN_172__(CurrentFloat, UseSafeRangeMin), 0.3000000), __NFUN_177__(__NFUN_195__(), UsePatience)))
	{
		GotoStateSave('RunToTargetShy');		
	}
	else
	{
		bDontSetFocus = true;
		MakeLessPatient(0.0500000);
		GotoStateSave('WalkToTargetShy');
	}
	return;
}
