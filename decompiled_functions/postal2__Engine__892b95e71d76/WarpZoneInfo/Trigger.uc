Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.WarpZoneInfo.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_154__(numDestinations, 0))
	{
		return;
	}
	nextPick = 0;
	J0x14:

	// End:0x41 [Loop If]
	if(__NFUN_130__(__NFUN_150__(nextPick, 8), __NFUN_123__(Destinations[nextPick], OtherSideURL)))
	{
		__NFUN_165__(nextPick);
		// [Loop Continue]
		goto J0x14;
	}
	__NFUN_165__(nextPick);
	// End:0x6F
	if(__NFUN_132__(__NFUN_151__(nextPick, 7), __NFUN_122__(Destinations[nextPick], "")))
	{
		nextPick = 0;
	}
	OtherSideURL = Destinations[nextPick];
	ForceGenerate();
	return;
}
