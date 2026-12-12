Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.DrawText'
function DrawText()
{
	local @NULL Canvas;

	// End:0x16
	if(__NFUN_114__(myHUD, none))
	{
		FindMyHudFIX(Canvas);
	}
	// End:0x36
	if(__NFUN_114__(myHUD, none))
	{
		// End:0x35
		foreach __NFUN_313__(Class'FPSGame.FPSHUD', myHUD)
		{
			// End:0x35
			break;			
		}		
	}
	// End:0x57
	if(__NFUN_129__(bNoIcons))
	{
		Str = ParseForKeys(Str, Canvas);
	}
	// End:0x22D
	if(__NFUN_119__(Canvas.Font, none))
	{
		SaveX = Canvas.CurX;
		SaveY = Canvas.CurY;
		X = float(int(SaveX));
		Y = float(int(SaveY));
		X2 = __NFUN_174__(X, ShadowOffsets[LatestFontIndex].X);
		Y2 = __NFUN_174__(Y, ShadowOffsets[LatestFontIndex].Y);
		// End:0x206
		if(__NFUN_132__(__NFUN_181__(X2, X), __NFUN_181__(Y2, Y)))
		{
			SaveColor = Canvas.DrawColor;
			SaveStyle = Canvas.Style;
			Canvas.SetPos(X2, Y2);
			Canvas.Style = 5;
			Canvas.DrawColor = ShadowColor;
			// End:0x18B
			if(__NFUN_180__(Fade, 0.0000000))
			{
				Fade = 255.0000000;
			}
			Canvas.DrawColor.A = byte(__NFUN_171__(float(ShadowColor.A), Fade));
			Canvas.__NFUN_465__(Str);
			Canvas.DrawColor = SaveColor;
			Canvas.SetPos(SaveX, SaveY);
			Canvas.Style = SaveStyle;
		}
		Canvas.__NFUN_465__(Str);
		// End:0x22D
		if(__NFUN_129__(bNoIcons))
		{
			DrawIconsOverText(Canvas);
		}
	}
	return;
}
