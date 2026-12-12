Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.NotifyResolutionChanged'
function NotifyResolutionChanged()
{
	local @NULL OldRes;

	CanvasScale = GetP2EUtils().GetCanvasScale(PlayerOwner);
	CurGroupCellSize.X = __NFUN_171__(__NFUN_171__(float(GroupCellTex.USize), GroupCellScale.X), CanvasScale);
	CurGroupCellSize.Y = __NFUN_171__(__NFUN_171__(float(GroupCellTex.VSize), GroupCellScale.Y), CanvasScale);
	CurCarouselRadius = __NFUN_171__(CarouselRadius, CanvasScale);
	ResetIndexes();
	SetDestinations(true);
	return;
}
