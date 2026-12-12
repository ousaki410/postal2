Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawGroupCell'
function DrawGroupCell()
{
	local @NULL C;

	GetP2EUtils().SetPos(C, CurPos.X, CurPos.Y);
	C.DrawColor = GroupCellColor;
	C.__NFUN_468__(GroupCellTex, CurGroupCellSize.X, CurGroupCellSize.Y, 0.0000000, 0.0000000, float(GroupCellTex.USize), float(GroupCellTex.VSize));
	C.DrawColor = NormalGroupElementColor;
	// End:0x14F
	if(__NFUN_154__(SelectedGroupIndex, GroupIdx))
	{
		GetP2EUtils().SetPos(C, CurPos.X, CurPos.Y);
		C.DrawColor = SelectedGroupElementColor;
		C.__NFUN_468__(SelectedGroupCellTex, CurGroupCellSize.X, CurGroupCellSize.Y, 0.0000000, 0.0000000, float(SelectedGroupCellTex.USize), float(SelectedGroupCellTex.VSize));
		C.DrawColor = NormalGroupElementColor;
	}
	C.Font = GroupFont;
	GetP2EUtils().SetFontScale(C, GetP2EUtils().GetFontScale(GroupFontSize, 48, CanvasScale));
	S = string(WeaponGroups[GroupIdx].InvGroup);
	C.__NFUN_470__(S, XL, YL);
	TextPos.X = __NFUN_174__(CurPos.X, __NFUN_175__(__NFUN_172__(CurGroupCellSize.X, float(2)), __NFUN_172__(XL, float(2))));
	TextPos.Y = __NFUN_174__(CurPos.Y, __NFUN_175__(__NFUN_172__(CurGroupCellSize.Y, float(2)), __NFUN_172__(YL, float(2))));
	GetP2EUtils().SetPos(C, TextPos.X, TextPos.Y);
	C.__NFUN_469__(S);
	GetP2EUtils().ResetFontScale(C);
	return;
}
