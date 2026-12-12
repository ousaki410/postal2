Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLGimpController.DanceWhenPissedOn.DecideNextState'
function DecideNextState()
{
	// End:0x2E
	if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.5000000), __NFUN_150__(TimesDanced, 5)))
	{
		__NFUN_165__(TimesDanced);
		__NFUN_113__(__NFUN_284__(), 'DanceAgain');		
	}
	else
	{
		// End:0x5E
		if(__NFUN_130__(__NFUN_255__(MyNextState, 'None'), __NFUN_255__(MyNextState, 'None')))
		{
			TimesDanced = 0;
			GotoNextState();			
		}
		else
		{
			TimesDanced = 0;
			__NFUN_113__('Thinking');
		}
	}
	return;
}
