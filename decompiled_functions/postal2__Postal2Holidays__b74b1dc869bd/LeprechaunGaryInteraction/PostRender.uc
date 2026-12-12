Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInteraction.PostRender'
function PostRender()
{
	local @NULL Canvas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(WishButtonFont, none), __NFUN_114__(ButtonTexture, none)))
	{
		return;
	}
	// End:0x29
	if(AreAnyRootWindowsRunning())
	{
		CloseMenu();
	}
	Canvas.Style = 1;
	Canvas.Font = WishButtonFont;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
	TopLeft.X = GetLeftBound(Canvas);
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	i = 0;
	J0xDD:

	// End:0x2F2 [Loop If]
	if(__NFUN_150__(i, Buttons.Length))
	{
		WishButtonPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(Buttons[i].pos.X, CanvasDimensions.X));
		WishButtonPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(Buttons[i].pos.Y, CanvasDimensions.Y));
		Canvas.SetPos(WishButtonPos.X, WishButtonPos.Y);
		DrawTexture(Canvas, ButtonTexture, Buttons[i].Scale, CanvasScale);
		WishButtonTextPos.X = __NFUN_174__(WishButtonPos.X, __NFUN_171__(Buttons[i].TextOffset.X, CanvasDimensions.X));
		WishButtonTextPos.Y = __NFUN_174__(WishButtonPos.Y, __NFUN_171__(Buttons[i].TextOffset.Y, CanvasDimensions.Y));
		// End:0x277
		if(IsHighlightedButton(i, CanvasScale, WishButtonPos))
		{
			bFoundButton = true;
			HighlightedButton = i;
			Canvas.SetDrawColor(255, 0, 0, 255);
		}
		Canvas.SetPos(WishButtonTextPos.X, WishButtonTextPos.Y);
		SetCanvasFontScale(Canvas, Buttons[i].TextScale);
		Canvas.__NFUN_465__(Buttons[i].Text);
		Canvas.SetDrawColor(255, 255, 255, 255);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xDD;
	}
	// End:0x308
	if(__NFUN_129__(bFoundButton))
	{
		HighlightedButton = -1;
	}
	// End:0x358
	if(__NFUN_119__(CursorTexture, none))
	{
		Canvas.SetPos(ViewportOwner.WindowsMouseX, ViewportOwner.WindowsMouseY);
		DrawTexture(Canvas, CursorTexture, CursorDrawScale, CanvasScale);
	}
	ResetCanvasFontScale(Canvas);
	return;
}
