Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	OKButton.WinLeft = __NFUN_175__(__NFUN_174__(ClientArea.WinLeft, ClientArea.WinWidth), float(104));
	OKButton.WinTop = __NFUN_174__(__NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), float(4));
	CloseButton.WinLeft = __NFUN_175__(__NFUN_174__(ClientArea.WinLeft, ClientArea.WinWidth), float(52));
	CloseButton.WinTop = __NFUN_174__(__NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), float(4));
	return;
}
