Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.CreateFactories'
function CreateFactories()
{
	local bool bUsePingedList;

	i = 0;
	J0x07:

	// End:0xF1 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x28
		if(__NFUN_122__(ListFactories[i], ""))
		{
			// [Explicit Break]
			goto J0xF1;
		}
		// End:0xDA
		if(__NFUN_132__(__NFUN_129__(bFallbackFactories), __NFUN_154__(FallbackFactory, i)))
		{
			Factories[i] = UBrowserServerListFactory(BuildObjectWithProperties(ListFactories[i]));
			Factories[i].PingedList = PingedList;
			Factories[i].UnpingedList = UnpingedList;
			// End:0xC0
			if(bUsePingedList)
			{
				Factories[i].Owner = PingedList;				
			}
			else
			{
				Factories[i].Owner = UnpingedList;
			}
		}
		QueryDone[i] = 0;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xF1:

	return;
}
