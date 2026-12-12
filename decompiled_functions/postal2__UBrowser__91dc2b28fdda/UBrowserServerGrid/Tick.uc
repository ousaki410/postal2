Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.Tick'
function Tick()
{
	local float DeltaTime;

	W = UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow'));
	// End:0xA6
	if(__NFUN_130__(__NFUN_154__(int(W.PingState), int(4)), __NFUN_114__(SelectedServer, none)))
	{
		SelectedServer = UBrowserServerList(W.PingedList.Next);
		// End:0x87
		if(__NFUN_132__(__NFUN_114__(SelectedServer, none), SelectedServer.bPinging))
		{
			SelectedServer = none;			
		}
		else
		{
			UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).AutoInfo(SelectedServer);
		}
	}
	// End:0x154
	if(__NFUN_154__(int(W.PingState), int(4)))
	{
		// End:0x142
		if(__NFUN_179__(TimePassed, float(AutoPingInterval)))
		{
			TimePassed = 0.0000000;
			// End:0x10F
			if(__NFUN_119__(SelectedServer, OldPingServer))
			{
				// End:0x104
				if(__NFUN_119__(OldPingServer, none))
				{
					OldPingServer.CancelPing();
				}
				OldPingServer = SelectedServer;
			}
			// End:0x142
			if(__NFUN_130__(__NFUN_119__(SelectedServer, none), __NFUN_129__(SelectedServer.bPinging)))
			{
				SelectedServer.PingServer(false, true, true);
			}
		}
		TimePassed = __NFUN_174__(TimePassed, DeltaTime);
	}
	return;
}
