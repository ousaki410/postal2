Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	LayoutBevel(C);
	W = UBrowserMainWindow(GetParent(Class'UBrowser.UBrowserMainWindow'));
	L = UBrowserSupersetList(SupersetList.Next);
	// End:0x81
	if(PingedList.bNeedUpdateCount)
	{
		PingedList.UpdateServerCount();
		PingedList.bNeedUpdateCount = false;
	}
	// End:0x187
	if(__NFUN_130__(__NFUN_119__(L, none), __NFUN_155__(int(PingState), int(3))))
	{
		P = L.SupersetWindow.PingState;
		PingState = P;
		// End:0xFD
		if(__NFUN_154__(int(P), int(0)))
		{
			TotalReturnedServers = L.SupersetWindow.UnpingedList.Count();
		}
		PingedServers = L.SupersetWindow.PingedList.Count();
		TotalServers = __NFUN_146__(L.SupersetWindow.UnpingedList.Count(), PingedServers);
		MyServers = PingedList.Count();
		E = L.SupersetWindow.ErrorString;		
	}
	else
	{
		P = PingState;
		// End:0x1B7
		if(__NFUN_154__(int(P), int(0)))
		{
			TotalReturnedServers = UnpingedList.Count();
		}
		PingedServers = PingedList.Count();
		TotalServers = __NFUN_146__(UnpingedList.Count(), PingedServers);
		MyServers = PingedList.Count();
		E = ErrorString;
	}
	// End:0x232
	if(__NFUN_151__(TotalServers, 0))
	{
		PercentComplete = int(__NFUN_172__(__NFUN_171__(float(PingedServers), 100.0000000), float(TotalServers)));
	}
	switch(P)
	{
		// End:0x29E
		case 0:
			// End:0x287
			if(__NFUN_151__(TotalReturnedServers, 0))
			{
				W.DefaultStatusBarText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(QueryServerText, " ("), ServerCountLeader), string(TotalReturnedServers)), " "), ServerCountName), ")"));				
			}
			else
			{
				W.DefaultStatusBarText(QueryServerText);
			}
			// End:0x3A9
			break;
		// End:0x2C1
		case 1:
			W.DefaultStatusBarText(__NFUN_112__(QueryFailedText, E));
			// End:0x3A9
			break;
		// End:0x2C6
		case 2:
		// End:0x34A
		case 3:
			W.DefaultStatusBarText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(PingingText, " "), string(PercentComplete)), "% "), CompleteText), ". "), ServerCountLeader), string(MyServers)), " "), ServerCountName), ", "), PlayerCountLeader), string(PingedList.TotalPlayers)), " "), PlayerCountName));
			// End:0x3A9
			break;
		// End:0x3A6
		case 4:
			W.DefaultStatusBarText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ServerCountLeader, string(MyServers)), " "), ServerCountName), ", "), PlayerCountLeader), string(PingedList.TotalPlayers)), " "), PlayerCountName));
			// End:0x3A9
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
