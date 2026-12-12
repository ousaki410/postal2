Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.SetDestinations'
protected function SetDestinations()
{
	local bool bNoInterp;

	GetP2EUtils().GetClientResolution(ViewportOwner.Actor, ClientRes);
	// End:0xA1
	if(__NFUN_129__(ValidIndexesSelected()))
	{
		DesGroupRowPos.Y = __NFUN_174__(ClientRes.Y, CurGroupCellSize.Y);
		DesCarouselPos.X = __NFUN_171__(CarouselPos.X, ClientRes.X);
		DesCarouselPos.Y = __NFUN_174__(__NFUN_174__(ClientRes.Y, CurCarouselRadius), __NFUN_172__(CurGroupCellSize.Y, float(2)));		
	}
	else
	{
		DesGroupRowPos.X = __NFUN_175__(__NFUN_171__(ClientRes.X, GroupBarPos.X), __NFUN_174__(__NFUN_172__(CurGroupCellSize.X, float(2)), __NFUN_171__(float(SelectedGroupIndex), CurGroupCellSize.X)));
		DesGroupRowPos.Y = __NFUN_175__(__NFUN_171__(ClientRes.Y, GroupBarPos.Y), CurGroupCellSize.Y);
		DesCarouselPos.X = __NFUN_171__(CarouselPos.X, ClientRes.X);
		DesCarouselPos.Y = __NFUN_171__(CarouselPos.Y, ClientRes.Y);
		DesCarouselWLOffset = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.X);
		DesGroupWLPos = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.Y);
	}
	// End:0x1CA
	if(bNoInterp)
	{
		CurGroupRowPos = DesGroupRowPos;
		CurCarouselWLOffset = DesCarouselWLOffset;
		CurCarouselPos = DesCarouselPos;
		CarouselAngle = DesCarouselAngle;
		CurGroupWLPos = DesGroupWLPos;
	}
	return;
}
