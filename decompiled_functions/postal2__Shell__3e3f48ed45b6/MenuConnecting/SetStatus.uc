Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuConnecting.SetStatus'
function SetStatus()
{
	local string M1;

	// End:0x11
	if(bDownloading)
	{
		bReceivingFile = true;
	}
	// End:0x1E9
	if(__NFUN_132__(__NFUN_129__(bReceivingFile), __NFUN_130__(bDownloading, bReceivingFile)))
	{
		Msg1 = M1;
		Msg2 = M2;
		// End:0x7C
		if(bDownloading)
		{
			Message1.SetText(Msg1);
			Message2.SetText(Msg2);			
		}
		else
		{
			Server = Msg2;
			// End:0xC0
			if(__NFUN_155__(__NFUN_126__(__NFUN_235__(Server), __NFUN_235__("postal2://")), -1))
			{
				Server = __NFUN_234__(Server, __NFUN_147__(__NFUN_125__(Server), 10));
			}
			Map = __NFUN_234__(Server, __NFUN_147__(__NFUN_147__(__NFUN_125__(Server), __NFUN_126__(Server, "/")), 1));
			Map = Class'MultiBase.MPGameInfo'.static.CleanMapName(Map);
			Server = __NFUN_128__(Server, __NFUN_126__(Server, "/"));
			Message1.SetText(Server);
			// End:0x1D5
			if(__NFUN_130__(__NFUN_132__(__NFUN_124__(Map, "Index"), __NFUN_124__(Map, "Entry")), __NFUN_119__(ShellRootWindow(Root).LoadingTexture, ShellRootWindow(Root).default.LoadingTexture)))
			{
				i = __NFUN_126__(string(ShellRootWindow(Root).LoadingTexture), ".");
				Map = __NFUN_128__(string(ShellRootWindow(Root).LoadingTexture), i);
				Map = Class'MultiBase.MPGameInfo'.static.CleanMapName(Map);
			}
			Message2.SetText(Map);
		}
	}
	return;
}
