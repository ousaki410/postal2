Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.RenderUWindow'
function RenderUWindow()
{
	local @NULL Canvas;

	Canvas.bNoSmooth = true;
	Canvas.Z = 1.0000000;
	Canvas.Style = 1;
	Canvas.DrawColor.R = 255;
	Canvas.DrawColor.G = 255;
	Canvas.DrawColor.B = 255;
	// End:0xDF
	if(__NFUN_130__(Viewport.bWindowsMouseAvailable, __NFUN_119__(Root, none)))
	{
		MouseX = __NFUN_172__(Viewport.WindowsMouseX, Root.GUIScale);
		MouseY = __NFUN_172__(Viewport.WindowsMouseY, Root.GUIScale);
	}
	// End:0xF5
	if(__NFUN_129__(bCreatedRoot))
	{
		CreateRootWindow(Canvas);
	}
	Root.bWindowVisible = true;
	Root.bUWindowActive = bUWindowActive;
	Root.bQuickKeyEnable = bQuickKeyEnable;
	// End:0x2C9
	if(__NFUN_132__(__NFUN_181__(Canvas.ClipX, OldClipX), __NFUN_181__(Canvas.ClipY, OldClipY)))
	{
		OldClipX = Canvas.ClipX;
		OldClipY = Canvas.ClipY;
		Root.WinTop = 0.0000000;
		Root.WinLeft = 0.0000000;
		Root.WinWidth = __NFUN_172__(Canvas.ClipX, Root.GUIScale);
		Root.WinHeight = __NFUN_172__(Canvas.ClipY, Root.GUIScale);
		Root.RealWidth = Canvas.ClipX;
		Root.RealHeight = Canvas.ClipY;
		Root.ClippingRegion.X = 0;
		Root.ClippingRegion.Y = 0;
		Root.ClippingRegion.W = int(Root.WinWidth);
		Root.ClippingRegion.H = int(Root.WinHeight);
		Root.Resized();
	}
	// End:0x2F5
	if(__NFUN_177__(MouseX, Root.WinWidth))
	{
		MouseX = Root.WinWidth;
	}
	// End:0x321
	if(__NFUN_177__(MouseY, Root.WinHeight))
	{
		MouseY = Root.WinHeight;
	}
	// End:0x339
	if(__NFUN_176__(MouseX, float(0)))
	{
		MouseX = 0.0000000;
	}
	// End:0x351
	if(__NFUN_176__(MouseY, float(0)))
	{
		MouseY = 0.0000000;
	}
	NewFocusWindow = Root.CheckKeyFocusWindow();
	// End:0x3C2
	if(__NFUN_119__(NewFocusWindow, Root.KeyFocusWindow))
	{
		Root.KeyFocusWindow.KeyFocusExit();
		Root.KeyFocusWindow = NewFocusWindow;
		Root.KeyFocusWindow.KeyFocusEnter();
	}
	Root.MoveMouse(MouseX, MouseY);
	Root.WindowEvent(9, Canvas, MouseX, MouseY, 0);
	// End:0x424
	if(__NFUN_132__(bUWindowActive, bQuickKeyEnable))
	{
		Root.DrawMouse(Canvas);
	}
	return;
}
