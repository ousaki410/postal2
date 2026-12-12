Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorCW.UpdateSizes'
function UpdateSizes()
{
	ListHeight = __NFUN_175__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), __NFUN_174__(DescAreaHeight, float(5)));
	ListWidth = __NFUN_175__(__NFUN_172__(BodyWidth, float(2)), float(__NFUN_145__(__NFUN_146__(30, 10), 2)));
	FrameExclude.WinTop = ControlOffset;
	FrameExclude.WinLeft = BodyLeft;
	FrameExclude.SetSize(ListWidth, ListHeight);
	FrameInclude.WinTop = ControlOffset;
	FrameInclude.WinLeft = __NFUN_175__(__NFUN_174__(BodyLeft, BodyWidth), ListWidth);
	FrameInclude.SetSize(ListWidth, ListHeight);
	DescAreaTop = __NFUN_174__(__NFUN_174__(FrameExclude.WinTop, FrameExclude.WinHeight), float(5));
	return;
}
