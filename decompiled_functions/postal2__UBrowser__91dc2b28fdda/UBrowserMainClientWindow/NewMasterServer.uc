Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainClientWindow.NewMasterServer'
function NewMasterServer()
{
	local string M;

	i = 0;
	J0x07:

	// End:0x92 [Loop If]
	if(__NFUN_123__(M, ""))
	{
		j = __NFUN_126__(M, __NFUN_236__(13));
		// End:0x5D
		if(__NFUN_155__(j, -1))
		{
			t = __NFUN_128__(M, j);
			M = __NFUN_127__(M, __NFUN_146__(j, 1));			
		}
		else
		{
			t = M;
			M = "";
		}
		// End:0x8F
		if(__NFUN_123__(t, ""))
		{
			NewServers[__NFUN_165__(i)] = t;
		}
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x205
	if(__NFUN_129__(bKeepMasterServer))
	{
		i = 0;
		J0xA4:

		// End:0x205 [Loop If]
		if(__NFUN_150__(i, 20))
		{
			// End:0x1FB
			if(__NFUN_254__(ServerListNames[i], 'UBrowserAll'))
			{
				bHadNewServer = false;
				j = 0;
				J0xD4:

				// End:0x1B1 [Loop If]
				if(__NFUN_150__(j, 9))
				{
					// End:0x1A7
					if(__NFUN_123__(FactoryWindows[i].ListFactories[j], NewServers[j]))
					{
						__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Received new master server [", string(j)), "] from UpdateServer: "), NewServers[j]));
						FactoryWindows[i].ListFactories[j] = NewServers[j];
						FactoryWindows[i].ListFactories[__NFUN_146__(j, 1)] = "";
						bHadNewServer = true;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0xD4;
				}
				// End:0x1FB
				if(bHadNewServer)
				{
					// End:0x1E9
					if(FactoryWindows[i].bHadInitialRefresh)
					{
						FactoryWindows[i].Refresh(false, true);
					}
					FactoryWindows[i].__NFUN_536__();
				}
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xA4;
		}
	}
	return;
}
