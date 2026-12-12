Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.DrawTextEx'
function DrawTextEx()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.Font = GetFont(FontSize, bPlainFont, CanvasWidth);
	Str = ParseForKeys(Str, Canvas);
	// End:0x86
	if(__NFUN_154__(int(Justify), int(1)))
	{
		Canvas.__NFUN_464__(Str, XL, YL);
		__NFUN_185__(X, XL);		
	}
	else
	{
		// End:0xC3
		if(__NFUN_154__(int(Justify), int(2)))
		{
			Canvas.__NFUN_464__(Str, XL, YL);
			__NFUN_185__(X, __NFUN_172__(XL, float(2)));
		}
	}
	Canvas.bCenter = false;
	Canvas.SetPos(X, Y);
	// End:0x116
	if(MyColor == EmptyColor)
	{
		Canvas.DrawColor = TextColor;		
	}
	else
	{
		Canvas.DrawColor = MyColor;
	}
	DrawText(Canvas, Str, 1.0000000, true);
	DrawIconsOverText(Canvas, X, Y, Justify);
	return;
}
