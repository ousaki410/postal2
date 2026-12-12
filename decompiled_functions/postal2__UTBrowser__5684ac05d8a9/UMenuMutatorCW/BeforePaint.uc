Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(ControlWidth, float(2))), float(2));
	UpdateSizes();
	KeepCheck.SetSize(CheckWidth, ControlHeight);
	KeepCheck.WinLeft = ControlLeft;
	DescWindow.SetSize(__NFUN_175__(BodyWidth, float(20)), DescAreaHeight);
	DescWindow.WinLeft = __NFUN_174__(BodyLeft, float(10));
	DescWindow.WinTop = DescAreaTop;
	return;
}
