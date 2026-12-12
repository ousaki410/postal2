Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DanceHere.DecideNextState'
function DecideNextState()
{
	// End:0x19
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		__NFUN_113__(__NFUN_284__(), 'DanceAgain');		
	}
	else
	{
		// End:0x42
		if(__NFUN_130__(__NFUN_255__(MyNextState, 'None'), __NFUN_255__(MyNextState, 'None')))
		{
			GotoNextState();			
		}
		else
		{
			__NFUN_113__(__NFUN_284__(), 'Begin');
		}
	}
	return;
}
