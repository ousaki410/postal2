Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.InvestigateDesiredThingRun.MoveCloser'
function MoveCloser()
{
	// End:0x5D
	if(__NFUN_130__(__NFUN_119__(Focus, none), __NFUN_129__(Focus.bDeleteMe)))
	{
		bDontSetFocus = true;
		SetEndGoal(Focus, 50.0000000);
		SetNextState(__NFUN_284__(), 'CloseEnough');
		ScreamState = 0;
		GotoStateSave('RunToTarget');		
	}
	else
	{
		__NFUN_113__(__NFUN_284__(), 'Complain');
	}
	return;
}
