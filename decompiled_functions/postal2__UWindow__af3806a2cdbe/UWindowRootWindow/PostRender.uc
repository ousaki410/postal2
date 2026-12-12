Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.PostRender'
function PostRender()
{
	local @NULL Canvas;

	Canvas.bNoSmooth = true;
	Canvas.Z = 1.0000000;
	Canvas.Style = 1;
	Canvas.DrawColor.R = 255;
	Canvas.DrawColor.G = 255;
	Canvas.DrawColor.B = 255;
	// End:0xDF
	if(__NFUN_130__(ViewportOwner.bWindowsMouseAvailable, __NFUN_119__(Root, none)))
	{
		MouseX = __NFUN_172__(ViewportOwner.WindowsMouseX, Root.GUIScale);
		MouseY = __NFUN_172__(ViewportOwner.WindowsMouseY, Root.GUIScale);
	}
	FullScreen = bool(GetPlayerOwner().ConsoleCommand("GETFULLSCREEN"));
	// End:0x25B
	if(__NFUN_132__(__NFUN_132__(__NFUN_181__(Canvas.ClipX, OldClipX), __NFUN_181__(Canvas.ClipY, OldClipY)), __NFUN_243__(FullScreen, OldFullScreen)))
	{
		OldFullScreen = FullScreen;
		OldClipX = Canvas.ClipX;
		OldClipY = Canvas.ClipY;
		WinTop = 0.0000000;
		WinLeft = 0.0000000;
		WinWidth = __NFUN_172__(Canvas.ClipX, Root.GUIScale);
		WinHeight = __NFUN_172__(Canvas.ClipY, Root.GUIScale);
		RealWidth = Canvas.ClipX;
		RealHeight = Canvas.ClipY;
		ClippingRegion.X = 0;
		ClippingRegion.Y = 0;
		ClippingRegion.W = int(Root.WinWidth);
		ClippingRegion.H = int(Root.WinHeight);
		Resized();
	}
	// End:0x275
	if(__NFUN_177__(MouseX, WinWidth))
	{
		MouseX = WinWidth;
	}
	// End:0x28F
	if(__NFUN_177__(MouseY, WinHeight))
	{
		MouseY = WinHeight;
	}
	// End:0x2A7
	if(__NFUN_176__(MouseX, float(0)))
	{
		MouseX = 0.0000000;
	}
	// End:0x2BF
	if(__NFUN_176__(MouseY, float(0)))
	{
		MouseY = 0.0000000;
	}
	NewFocusWindow = CheckKeyFocusWindow();
	// End:0x303
	if(__NFUN_119__(NewFocusWindow, KeyFocusWindow))
	{
		KeyFocusWindow.KeyFocusExit();
		KeyFocusWindow = NewFocusWindow;
		KeyFocusWindow.KeyFocusEnter();
	}
	MoveMouse(MouseX, MouseY);
	WindowEvent(9, Canvas, MouseX, MouseY, 0);
	DrawMouse(Canvas);
	return;
}
