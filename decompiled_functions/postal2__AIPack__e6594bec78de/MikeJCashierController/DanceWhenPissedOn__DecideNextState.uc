Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MikeJCashierController.DanceWhenPissedOn.DecideNextState'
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
