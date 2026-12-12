Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawNormalSelector'
function DrawNormalSelector()
{
	local @NULL C;

	C.Style = 5;
	C.Z = 1.0000000;
	CanvasScale = GetP2EUtils().GetCanvasScale(PlayerOwner);
	GetP2EUtils().GetClientResolution(PlayerOwner, ClientRes);
	CurPos.X = __NFUN_171__(C.ClipX, GetLeftBound(C));
	// End:0xC7
	if(bFullscreen)
	{
		GetP2EUtils().SetDrawingRegion(C, 0.0000000, 0.0000000, C.ClipX, C.ClipY);		
	}
	else
	{
		GetP2EUtils().SetDrawingRegion(C, CurPos.X, __NFUN_171__(C.ClipY, 0.5000000), __NFUN_175__(__NFUN_171__(C.ClipX, GetRightBound(C)), CurPos.X), __NFUN_171__(C.ClipY, 0.5000000));
	}
	CurPos = CurGroupRowPos;
	// End:0x26F
	if(ValidIndexesSelected())
	{
		C.Font = GroupWNameFont;
		GetP2EUtils().SetFontScale(C, GetP2EUtils().GetFontScale(GroupWNameFontSize, 48, CanvasScale));
		S = WeaponGroups[SelectedGroupIndex].WList[SelectedWListIndex].default.ItemName;
		C.__NFUN_470__(S, XL, YL);
		C.SetDrawColor(255, 255, 255, 192);
		GetP2EUtils().SetPos(C, __NFUN_175__(__NFUN_171__(GroupBarPos.X, ClientRes.X), __NFUN_172__(XL, float(2))), __NFUN_174__(__NFUN_174__(CurPos.Y, CurGroupCellSize.Y), __NFUN_172__(__NFUN_171__(YL, GroupBarWNameSpacing), float(2))));
		C.__NFUN_469__(S);
		GetP2EUtils().ResetFontScale(C);
	}
	i = 0;
	J0x276:

	// End:0x473 [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		GetP2EUtils().SetDrawingRegion(C, CurPos.X, CurPos.Y, CurGroupCellSize.X, CurGroupCellSize.Y);
		DrawGroupCell(C, CurPos, i, CanvasScale);
		GetP2EUtils().UnsetDrawingRegion(C);
		// End:0x453
		if(__NFUN_130__(ValidIndexesSelected(), __NFUN_154__(SelectedGroupIndex, i)))
		{
			GetP2EUtils().SetDrawingRegion(C, C.OrgX, C.OrgY, C.ClipX, __NFUN_175__(CurPos.Y, C.OrgY));
			__NFUN_184__(CurPos.Y, CurGroupWLPos);
			j = 0;
			J0x37D:

			// End:0x429 [Loop If]
			if(__NFUN_150__(j, WeaponGroups[i].WList.Length))
			{
				__NFUN_185__(CurPos.Y, CurGroupCellSize.Y);
				GetP2EUtils().SetDrawingRegion(C, CurPos.X, CurPos.Y, CurGroupCellSize.X, CurGroupCellSize.Y);
				DrawWeaponListCell(C, CurPos, i, j, CanvasScale);
				GetP2EUtils().UnsetDrawingRegion(C);
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x37D;
			}
			GetP2EUtils().UnsetDrawingRegion(C);
			CurPos.Y = CurGroupRowPos.Y;
		}
		__NFUN_184__(CurPos.X, CurGroupCellSize.X);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x276;
	}
	J0x473:

	// End:0x491 [Loop If]
	if(GetP2EUtils().UnsetDrawingRegion(C))
	{		
		// [Loop Continue]
		goto J0x473;
	}
	return;
}
