Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuBotmatchWindow.WindowShown'
function WindowShown()
{
	super(UWindowWindow).WindowShown();
	// End:0x6B
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_176__(WinLeft, float(0)), __NFUN_176__(WinTop, float(16))), __NFUN_177__(__NFUN_174__(WinLeft, WinWidth), Root.WinWidth)), __NFUN_177__(__NFUN_174__(WinTop, WinHeight), Root.WinHeight)))
	{
		SetSizePos();
	}
	return;
}
