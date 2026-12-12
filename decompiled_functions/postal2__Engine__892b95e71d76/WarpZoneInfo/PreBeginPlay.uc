Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.WarpZoneInfo.PreBeginPlay'
function PreBeginPlay()
{
	super.PreBeginPlay();
	Generate();
	numDestinations = 0;
	J0x13:

	// End:0x46 [Loop If]
	if(__NFUN_150__(numDestinations, 8))
	{
		// End:0x3B
		if(__NFUN_123__(Destinations[numDestinations], ""))
		{
			__NFUN_165__(numDestinations);			
		}
		else
		{
			numDestinations = 8;
		}
		// [Loop Continue]
		goto J0x13;
	}
	// End:0x6C
	if(__NFUN_130__(__NFUN_151__(numDestinations, 0), __NFUN_122__(OtherSideURL, "")))
	{
		OtherSideURL = Destinations[0];
	}
	return;
}
