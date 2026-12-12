Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserSubsetFact.Query'
function Query()
{
	local bool bBySuperset;

	super.Query(bBySuperset, bInitial);
	W = UBrowserMainClientWindow(Owner.Owner.GetParent(Class'UBrowser.UBrowserMainClientWindow'));
	i = 0;
	J0x41:

	// End:0xB5 [Loop If]
	if(__NFUN_150__(i, 20))
	{
		// End:0xAB
		if(__NFUN_254__(W.ServerListNames[i], SupersetTag))
		{
			SupersetWindow = W.FactoryWindows[i];
			List = W.FactoryWindows[i].PingedList;
			// [Explicit Break]
			goto J0xB5;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x41;
	}
	J0xB5:

	// End:0xF0
	if(__NFUN_119__(SupersetWindow, none))
	{
		SupersetWindow.AddSubset(self);
		Owner.Owner.AddSuperSet(SupersetWindow);		
	}
	else
	{
		QueryFinished(false, __NFUN_112__(NotFoundError, string(SupersetTag)));
	}
	// End:0x128
	if(__NFUN_114__(List, none))
	{
		QueryFinished(false, __NFUN_112__(NotReadyError, string(SupersetTag)));		
	}
	else
	{
		// End:0x15A
		if(__NFUN_130__(__NFUN_129__(bBySuperset), __NFUN_129__(bInitial)))
		{
			List.Owner.Refresh();
			return;
		}
		L = UBrowserServerList(List.Next);
		J0x173:

		// End:0x1A5 [Loop If]
		if(__NFUN_119__(L, none))
		{
			ConsiderItem(L);
			L = UBrowserServerList(L.Next);
			// [Loop Continue]
			goto J0x173;
		}
		QueryFinished(true);
	}
	return;
}
