Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DrawDebugList'
function DrawDebugList()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	CanvasScale = __NFUN_172__(Canvas.ClipY, float(768));
	FontScale = __NFUN_171__(__NFUN_172__(__NFUN_171__(9.0000000, 1.3300000), float(48)), CanvasScale);
	Canvas.Font = Font'P2Fonts.Plain48';
	Canvas.__NFUN_470__("TEST", XL, YL);
	__NFUN_182__(XL, FontScale);
	__NFUN_182__(YL, FontScale);
	Canvas.FontScaleX = FontScale;
	Canvas.FontScaleY = FontScale;
	X = __NFUN_171__(Canvas.ClipX, 0.1000000);
	Y = __NFUN_171__(Canvas.ClipY, 0.1000000);
	i = 0;
	J0xFA:

	// End:0x271 [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		Canvas.SetDrawColor(255, 255, 255, 192);
		Canvas.SetPos(X, Y);
		Canvas.__NFUN_465__(__NFUN_168__("GROUP", string(WeaponGroups[i].InvGroup)));
		__NFUN_184__(Y, YL);
		j = 0;
		J0x174:

		// End:0x267 [Loop If]
		if(__NFUN_150__(j, WeaponGroups[i].WList.Length))
		{
			// End:0x1C9
			if(__NFUN_130__(__NFUN_154__(i, SelectedGroupIndex), __NFUN_154__(j, SelectedWListIndex)))
			{
				Canvas.SetDrawColor(255, 255, 0, 192);				
			}
			else
			{
				Canvas.SetDrawColor(255, 255, 255, 192);
			}
			Canvas.SetPos(X, Y);
			Canvas.__NFUN_465__(__NFUN_168__(__NFUN_112__("      ", WeaponGroups[i].WList[j].ItemName), string(WeaponGroups[i].WList[j].GroupOffset)));
			__NFUN_184__(Y, YL);
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x174;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xFA;
	}
	Canvas.SetDrawColor(255, 255, 255, 192);
	X = __NFUN_171__(Canvas.ClipX, 0.9000000);
	Y = __NFUN_171__(Canvas.ClipY, 0.1000000);
	S = __NFUN_168__("Cur. carousel angle:", string(CarouselAngle));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	__NFUN_184__(Y, YL);
	S = __NFUN_168__("Dest. carousel angle:", string(DesCarouselAngle));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	__NFUN_184__(Y, YL);
	S = __NFUN_168__("CurCarouselPos.X:", string(CurCarouselPos.X));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	__NFUN_184__(Y, YL);
	S = __NFUN_168__("CurCarouselPos.Y:", string(CurCarouselPos.Y));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	__NFUN_184__(Y, YL);
	S = __NFUN_168__("DesCarouselPos.X:", string(DesCarouselPos.X));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	__NFUN_184__(Y, YL);
	S = __NFUN_168__("DesCarouselPos.Y:", string(DesCarouselPos.Y));
	Canvas.__NFUN_470__(S, XL, YL);
	Canvas.SetPos(__NFUN_175__(X, XL), Y);
	Canvas.__NFUN_465__(S);
	Canvas.FontScaleX = 1.0000000;
	Canvas.FontScaleY = 1.0000000;
	return;
}
