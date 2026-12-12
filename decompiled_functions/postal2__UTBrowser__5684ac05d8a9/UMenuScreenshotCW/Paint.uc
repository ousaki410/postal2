Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuScreenshotCW.Paint'
function Paint()
{
	local @NULL C;

	DrawStretchedTexture(C, 0.0000000, 0.0000000, WinWidth, WinHeight, Texture'UWindow.BlackTexture');
	// End:0x39F
	if(__NFUN_119__(Screenshot, none))
	{
		W = float(__NFUN_249__(int(WinWidth), Screenshot.USize));
		H = float(__NFUN_249__(int(WinHeight), Screenshot.VSize));
		// End:0x87
		if(__NFUN_177__(W, H))
		{
			W = H;
		}
		// End:0xA1
		if(__NFUN_177__(H, W))
		{
			H = W;
		}
		X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
		Y = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
		C.DrawColor.R = 255;
		C.DrawColor.G = 255;
		C.DrawColor.B = 255;
		DrawStretchedTexture(C, X, Y, W, H, Screenshot);
		C.Font = Root.Fonts[0];
		// End:0x227
		if(__NFUN_123__(IdealPlayerCount, ""))
		{
			TextSize(C, __NFUN_168__(IdealPlayerCount, PlayersText), W, H);
			X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			Y = __NFUN_175__(WinHeight, __NFUN_171__(H, float(2)));
			C.DrawColor = ShadowColor;
			ClipText(C, __NFUN_174__(X, float(1)), __NFUN_174__(Y, float(1)), __NFUN_168__(IdealPlayerCount, PlayersText));
			C.DrawColor = TextColor;
			ClipText(C, X, Y, __NFUN_168__(IdealPlayerCount, PlayersText));
		}
		// End:0x2E3
		if(__NFUN_123__(MapAuthor, ""))
		{
			TextSize(C, MapAuthor, W, H);
			X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			Y = __NFUN_175__(WinHeight, __NFUN_171__(H, float(3)));
			C.DrawColor = ShadowColor;
			ClipText(C, __NFUN_174__(X, float(1)), __NFUN_174__(Y, float(1)), MapAuthor);
			C.DrawColor = TextColor;
			ClipText(C, X, Y, MapAuthor);
		}
		// End:0x39F
		if(__NFUN_123__(MapTitle, ""))
		{
			TextSize(C, MapTitle, W, H);
			X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			Y = __NFUN_175__(WinHeight, __NFUN_171__(H, float(4)));
			C.DrawColor = ShadowColor;
			ClipText(C, __NFUN_174__(X, float(1)), __NFUN_174__(Y, float(1)), MapTitle);
			C.DrawColor = TextColor;
			ClipText(C, X, Y, MapTitle);
		}
	}
	return;
}
