Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.KaraokeMenu.NextMenuItem'
function NextMenuItem()
{
	local int offset;

	NextButton = -1;
	// End:0x41
	if(__NFUN_154__(HighlightedButton, -1))
	{
		// End:0x37
		if(__NFUN_150__(offset, 0))
		{
			NextButton = __NFUN_147__(Buttons.Length, 1);			
		}
		else
		{
			NextButton = 0;
		}		
	}
	else
	{
		NextButton = __NFUN_146__(HighlightedButton, offset);
		// End:0x70
		if(__NFUN_150__(NextButton, 0))
		{
			NextButton = __NFUN_147__(Buttons.Length, 1);			
		}
		else
		{
			// End:0x87
			if(__NFUN_153__(NextButton, Buttons.Length))
			{
				NextButton = 0;
			}
		}
	}
	// End:0x243
	if(__NFUN_130__(__NFUN_155__(NextButton, -1), __NFUN_129__(bSteamDeck)))
	{
		MouseX = __NFUN_174__(__NFUN_174__(__NFUN_171__(CanvasLeftBound, CanvasClip.X), __NFUN_171__(Buttons[NextButton].pos.X, CanvasDimensions.X)), __NFUN_171__(__NFUN_171__(Buttons[NextButton].Scale.X, 0.5000000), float(ButtonTexture.USize)));
		MouseY = __NFUN_174__(__NFUN_171__(Buttons[NextButton].pos.Y, CanvasDimensions.Y), __NFUN_171__(__NFUN_171__(Buttons[NextButton].Scale.Y, 0.5000000), float(ButtonTexture.VSize)));
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("canvasclip", string(CanvasClip.X)), string(CanvasClip.Y)), "leftbound"), string(CanvasLeftBound)), "mousexy"), string(MouseX)), string(MouseY)));
		IntMouseX = int(MouseX);
		IntMouseY = int(MouseY);
		UWindowRootWindow(Master.BaseMenu).MoveMouse(MouseX, MouseY);
		// End:0x240
		if(PlatformIsWindows())
		{
			ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
		}		
	}
	else
	{
		DesiredItemButton = NextButton;
	}
	return;
}
