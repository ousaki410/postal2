Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.Resized'
function Resized()
{
	local float W;

	super.Resized();
	W = __NFUN_175__(WinWidth, VertSB.WinWidth);
	ngStats.WinWidth = __NFUN_175__(__NFUN_171__(W, 0.0600000), float(1));
	Password.WinWidth = __NFUN_175__(__NFUN_171__(W, 0.1000000), float(1));
	Ver.WinWidth = __NFUN_175__(__NFUN_171__(W, 0.0800000), float(1));
	return;
}
