Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.Resized'
function Resized()
{
	local float W;

	super(UWindowGrid).Resized();
	W = __NFUN_175__(WinWidth, VertSB.WinWidth);
	// End:0xB4
	if(bShowGameTypes)
	{
		Server.WinWidth = __NFUN_171__(W, 0.2700000);
		GameType.WinWidth = __NFUN_171__(W, 0.1500000);
		Ping.WinWidth = __NFUN_171__(W, 0.0700000);
		MapName.WinWidth = __NFUN_171__(W, 0.1900000);
		Players.WinWidth = __NFUN_171__(W, 0.0800000);		
	}
	else
	{
		Server.WinWidth = __NFUN_171__(W, 0.3600000);
		GameType.WinWidth = 0.0000000;
		Ping.WinWidth = __NFUN_171__(W, 0.0900000);
		MapName.WinWidth = __NFUN_171__(W, 0.2100000);
		Players.WinWidth = __NFUN_171__(W, 0.1000000);
	}
	return;
}
