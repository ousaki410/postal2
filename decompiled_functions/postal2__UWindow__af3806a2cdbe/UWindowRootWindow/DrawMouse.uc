Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.DrawMouse'
function DrawMouse()
{
	local @NULL C;

	// End:0x37
	if(ViewportOwner.bWindowsMouseAvailable)
	{
		ViewportOwner.SelectedCursor = MouseWindow.Cursor.WindowsCursor;		
	}
	else
	{
		// End:0x149
		if(__NFUN_129__(bUsingJoystick))
		{
			C.DrawColor.R = 255;
			C.DrawColor.G = 255;
			C.DrawColor.B = 255;
			C.DrawColor.A = 255;
			C.bNoSmooth = true;
			C.Style = 2;
			C.SetPos(__NFUN_175__(__NFUN_171__(MouseX, GUIScale), float(MouseWindow.Cursor.HotX)), __NFUN_175__(__NFUN_171__(MouseY, GUIScale), float(MouseWindow.Cursor.HotY)));
			C.DrawIcon(MouseWindow.Cursor.Tex, 1.0000000);
			C.Style = 1;
		}
	}
	return;
}
