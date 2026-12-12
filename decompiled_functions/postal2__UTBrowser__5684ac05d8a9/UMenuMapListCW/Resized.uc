Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.Resized'
function Resized()
{
	local float ListWidth;

	super(UWindowWindow).Resized();
	ListWidth = __NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(__NFUN_145__(__NFUN_146__(30, 10), 2)));
	FrameExclude.WinTop = 18.0000000;
	FrameExclude.WinLeft = 0.0000000;
	FrameExclude.SetSize(ListWidth, __NFUN_175__(WinHeight, float(18)));
	FrameInclude.WinTop = 18.0000000;
	FrameInclude.WinLeft = __NFUN_175__(WinWidth, ListWidth);
	FrameInclude.SetSize(ListWidth, __NFUN_175__(WinHeight, float(18)));
	return;
}
