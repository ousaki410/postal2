Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.KaraokeMenu.PostRender'
function PostRender()
{
	local @NULL Canvas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(SongFont, none), __NFUN_114__(ButtonTexture, none)))
	{
		return;
	}
	// End:0x29
	if(AreAnyRootWindowsRunning())
	{
		CloseMenu();
	}
	Canvas.Style = 1;
	Canvas.Font = SongFont;
	CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
	TopLeft.X = GetLeftBound(Canvas);
	CanvasLeftBound = TopLeft.X;
	CanvasClip.X = Canvas.ClipX;
	CanvasClip.Y = Canvas.ClipY;
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	i = 0;
	J0x108:

	// End:0x39D [Loop If]
	if(__NFUN_150__(i, Buttons.Length))
	{
		// End:0x158
		if(__NFUN_130__(__NFUN_150__(i, SongInfos.Length), SongInfos[i].SongDisabled))
		{
			Canvas.SetDrawColor(128, 128, 128, 255);			
		}
		else
		{
			Canvas.SetDrawColor(255, 255, 255, 255);
		}
		WishButtonPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(Buttons[i].pos.X, CanvasDimensions.X));
		WishButtonPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(Buttons[i].pos.Y, CanvasDimensions.Y));
		Canvas.SetPos(WishButtonPos.X, WishButtonPos.Y);
		DrawTexture(Canvas, ButtonTexture, Buttons[i].Scale, CanvasScale);
		WishButtonTextPos.X = __NFUN_174__(WishButtonPos.X, __NFUN_171__(Buttons[i].TextOffset.X, CanvasDimensions.X));
		WishButtonTextPos.Y = __NFUN_174__(WishButtonPos.Y, __NFUN_171__(Buttons[i].TextOffset.Y, CanvasDimensions.Y));
		// End:0x339
		if(IsHighlightedButton(i, CanvasScale, WishButtonPos))
		{
			bFoundButton = true;
			HighlightedButton = i;
			// End:0x322
			if(__NFUN_130__(__NFUN_150__(i, SongInfos.Length), SongInfos[i].SongDisabled))
			{
				Canvas.SetDrawColor(128, 0, 0, 255);				
			}
			else
			{
				Canvas.SetDrawColor(255, 0, 0, 255);
			}
		}
		Canvas.SetPos(WishButtonTextPos.X, WishButtonTextPos.Y);
		SetCanvasFontScale(Canvas, Buttons[i].TextScale);
		Canvas.__NFUN_465__(Buttons[i].Text);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x108;
	}
	// End:0x3B3
	if(__NFUN_129__(bFoundButton))
	{
		HighlightedButton = -1;
	}
	// End:0x403
	if(__NFUN_119__(CursorTexture, none))
	{
		Canvas.SetPos(ViewportOwner.WindowsMouseX, ViewportOwner.WindowsMouseY);
		DrawTexture(Canvas, CursorTexture, CursorDrawScale, CanvasScale);
	}
	ResetCanvasFontScale(Canvas);
	return;
}
