Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawCarouselSelector'
function DrawCarouselSelector()
{
	local @NULL C;

	C.Style = 5;
	C.Z = 1.0000000;
	CanvasScale = GetP2EUtils().GetCanvasScale(PlayerOwner);
	GetP2EUtils().GetClientResolution(PlayerOwner, ClientRes);
	WNamePos.X = __NFUN_171__(C.ClipX, GetLeftBound(C));
	GetP2EUtils().SetDrawingRegion(C, WNamePos.X, 0.0000000, __NFUN_175__(__NFUN_171__(C.ClipX, GetRightBound(C)), WNamePos.X), C.ClipY);
	WNamePos.X = DesCarouselPos.X;
	WNamePos.Y = __NFUN_175__(__NFUN_175__(DesCarouselPos.Y, CurCarouselRadius), __NFUN_171__(__NFUN_171__(CurGroupCellSize.Y, 1.5000000), CarouselWBarSpacing));
	// End:0x235
	if(ValidIndexesSelected())
	{
		C.Font = GroupWNameFont;
		GetP2EUtils().SetFontScale(C, GetP2EUtils().GetFontScale(18, 48, CanvasScale));
		S = WeaponGroups[SelectedGroupIndex].WList[SelectedWListIndex].default.ItemName;
		C.__NFUN_470__(S, XL, YL);
		C.SetDrawColor(255, 255, 255, 192);
		GetP2EUtils().SetPos(C, __NFUN_175__(WNamePos.X, __NFUN_172__(XL, float(2))), __NFUN_175__(WNamePos.Y, __NFUN_171__(CurGroupCellSize.Y, CarouselWNameSpacing)));
		C.__NFUN_469__(S);
		GetP2EUtils().ResetFontScale(C);
	}
	i = 0;
	J0x23C:

	// End:0x45F [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		diff = __NFUN_175__(CarouselAngle, WeaponGroupAngles[i]);
		CurPos.X = __NFUN_175__(__NFUN_174__(CurCarouselPos.X, __NFUN_171__(__NFUN_169__(CurCarouselRadius), __NFUN_187__(__NFUN_172__(__NFUN_171__(diff, 3.1415927), float(180))))), __NFUN_172__(CurGroupCellSize.X, float(2)));
		CurPos.Y = __NFUN_175__(__NFUN_175__(CurCarouselPos.Y, __NFUN_171__(CurCarouselRadius, __NFUN_188__(__NFUN_172__(__NFUN_171__(diff, 3.1415927), float(180))))), __NFUN_172__(CurGroupCellSize.Y, float(2)));
		GetP2EUtils().SetDrawingRegion(C, CurPos.X, CurPos.Y, CurGroupCellSize.X, CurGroupCellSize.Y);
		DrawGroupCell(C, CurPos, i, CanvasScale);
		GetP2EUtils().UnsetDrawingRegion(C);
		// End:0x455
		if(__NFUN_130__(ValidIndexesSelected(), __NFUN_154__(SelectedGroupIndex, i)))
		{
			CurPos = WNamePos;
			__NFUN_185__(CurPos.X, __NFUN_174__(CurCarouselWLOffset, __NFUN_172__(CurGroupCellSize.X, float(2))));
			j = 0;
			J0x3A9:

			// End:0x455 [Loop If]
			if(__NFUN_150__(j, WeaponGroups[i].WList.Length))
			{
				GetP2EUtils().SetDrawingRegion(C, CurPos.X, CurPos.Y, CurGroupCellSize.X, CurGroupCellSize.Y);
				DrawWeaponListCell(C, CurPos, i, j, CanvasScale);
				GetP2EUtils().UnsetDrawingRegion(C);
				__NFUN_184__(CurPos.X, CurGroupCellSize.X);
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x3A9;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x23C;
	}
	J0x45F:

	// End:0x47D [Loop If]
	if(GetP2EUtils().UnsetDrawingRegion(C))
	{		
		// [Loop Continue]
		goto J0x45F;
	}
	return;
}
