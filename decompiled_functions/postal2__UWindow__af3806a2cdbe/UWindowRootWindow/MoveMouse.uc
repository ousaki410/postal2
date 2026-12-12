Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.MoveMouse'
function MoveMouse()
{
	local float X;

	MouseX = X;
	MouseY = Y;
	// End:0x3A
	if(__NFUN_129__(bMouseCapture))
	{
		NewMouseWindow = FindWindowUnder(X, Y);		
	}
	else
	{
		NewMouseWindow = MouseWindow;
	}
	// End:0x7D
	if(__NFUN_119__(NewMouseWindow, MouseWindow))
	{
		MouseWindow.MouseLeave();
		NewMouseWindow.MouseEnter();
		MouseWindow = NewMouseWindow;
	}
	// End:0xED
	if(__NFUN_132__(__NFUN_181__(MouseX, OldMouseX), __NFUN_181__(MouseY, OldMouseY)))
	{
		bUsingJoystick = false;
		OldMouseX = MouseX;
		OldMouseY = MouseY;
		MouseWindow.GetMouseXY(tX, tY);
		MouseWindow.MouseMove(tX, tY);
	}
	return;
}
