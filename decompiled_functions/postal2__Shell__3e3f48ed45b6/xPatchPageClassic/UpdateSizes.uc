Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.UpdateSizes'
function UpdateSizes()
{
	ListHeight = __NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop));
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
