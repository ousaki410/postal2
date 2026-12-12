Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawClipDebug'
function DrawClipDebug()
{
	local @NULL C;

	C.Style = 5;
	C.Z = 1.0000000;
	CanvasScale = GetP2EUtils().GetCanvasScale(PlayerOwner);
	GetP2EUtils().GetClientResolution(PlayerOwner, ClientRes);
	GetP2EUtils().SetDrawingRegion(C, __NFUN_171__(C.ClipX, 0.2500000), __NFUN_171__(C.ClipY, 0.2500000), __NFUN_171__(C.ClipX, 0.5000000), __NFUN_171__(C.ClipY, 0.5000000));
	BoxPos.X = ViewportOwner.WindowsMouseX;
	BoxPos.Y = ViewportOwner.WindowsMouseY;
	BoxSize.X = __NFUN_171__(300.0000000, CanvasScale);
	BoxSize.Y = __NFUN_171__(150.0000000, CanvasScale);
	GetP2EUtils().SetDrawingRegion(C, BoxPos.X, BoxPos.Y, BoxSize.X, BoxSize.Y);
	GetP2EUtils().SetPos(C, BoxPos.X, BoxPos.Y);
	C.__NFUN_468__(GroupCellTex, BoxSize.X, BoxSize.Y, 0.0000000, 0.0000000, float(GroupCellTex.USize), float(GroupCellTex.VSize));
	S = __NFUN_168__(__NFUN_168__(__NFUN_168__(string(C.OrgX), string(C.OrgY)), string(C.ClipX)), string(C.ClipY));
	C.Font = GroupFont;
	GetP2EUtils().SetFontScale(C, GetP2EUtils().GetFontScale(15, 48, CanvasScale));
	C.__NFUN_470__(S, TS.X, TS.Y);
	GetP2EUtils().SetPos(C, __NFUN_174__(BoxPos.X, __NFUN_175__(__NFUN_172__(BoxSize.X, float(2)), __NFUN_172__(TS.X, float(2)))), __NFUN_174__(BoxPos.Y, __NFUN_175__(__NFUN_172__(BoxSize.Y, float(2)), __NFUN_172__(TS.Y, float(2)))));
	C.SetDrawColor(255, 255, 255, 255);
	C.__NFUN_469__(S);
	GetP2EUtils().ResetFontScale(C);
	J0x339:

	// End:0x357 [Loop If]
	if(GetP2EUtils().UnsetDrawingRegion(C))
	{		
		// [Loop Continue]
		goto J0x339;
	}
	return;
}
