Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.PostRender'
function PostRender()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(PlayerOwner, none))
	{
		return;
	}
	// End:0x31
	if(__NFUN_132__(__NFUN_114__(PlayerOwner.Pawn, none), __NFUN_154__(WeaponGroups.Length, 0)))
	{
		return;
	}
	// End:0x4F
	if(__NFUN_154__(int(SelectorType), int(1)))
	{
		DrawCarouselSelector(Canvas);		
	}
	else
	{
		DrawNormalSelector(Canvas);
	}
	return;
}
