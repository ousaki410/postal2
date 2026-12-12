Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorFrameCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	frame.WinLeft = 5.0000000;
	frame.WinTop = 5.0000000;
	frame.SetSize(__NFUN_175__(WinWidth, float(10)), __NFUN_175__(WinHeight, float(10)));
	return;
}
