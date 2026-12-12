Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.Created'
function Created()
{
	LookAndFeel = GetLookAndFeel(LookAndFeelClass);
	SetupFonts();
	NormalCursor.Tex = Texture'UWindow.Icons.MouseCursor';
	NormalCursor.HotX = 0;
	NormalCursor.HotY = 0;
	NormalCursor.WindowsCursor = ViewportOwner.0;
	MoveCursor.Tex = Texture'UWindow.Icons.MouseMove';
	MoveCursor.HotX = 8;
	MoveCursor.HotY = 8;
	MoveCursor.WindowsCursor = ViewportOwner.1;
	DiagCursor1.Tex = Texture'UWindow.Icons.MouseDiag1';
	DiagCursor1.HotX = 8;
	DiagCursor1.HotY = 8;
	DiagCursor1.WindowsCursor = ViewportOwner.4;
	HandCursor.Tex = Texture'UWindow.Icons.MouseHand';
	HandCursor.HotX = 11;
	HandCursor.HotY = 1;
	HandCursor.WindowsCursor = ViewportOwner.0;
	HSplitCursor.Tex = Texture'UWindow.Icons.MouseHSplit';
	HSplitCursor.HotX = 9;
	HSplitCursor.HotY = 9;
	HSplitCursor.WindowsCursor = ViewportOwner.5;
	VSplitCursor.Tex = Texture'UWindow.Icons.MouseVSplit';
	VSplitCursor.HotX = 9;
	VSplitCursor.HotY = 9;
	VSplitCursor.WindowsCursor = ViewportOwner.3;
	DiagCursor2.Tex = Texture'UWindow.Icons.MouseDiag2';
	DiagCursor2.HotX = 7;
	DiagCursor2.HotY = 7;
	DiagCursor2.WindowsCursor = ViewportOwner.2;
	NSCursor.Tex = Texture'UWindow.Icons.MouseNS';
	NSCursor.HotX = 3;
	NSCursor.HotY = 7;
	NSCursor.WindowsCursor = ViewportOwner.3;
	WECursor.Tex = Texture'UWindow.Icons.MouseWE';
	WECursor.HotX = 7;
	WECursor.HotY = 3;
	WECursor.WindowsCursor = ViewportOwner.5;
	WaitCursor.Tex = Texture'UWindow.Icons.MouseWait';
	WECursor.HotX = 6;
	WECursor.HotY = 9;
	WECursor.WindowsCursor = ViewportOwner.6;
	HotkeyWindows = new Class'UWindow.UWindowHotkeyWindowList';
	HotkeyWindows.Last = HotkeyWindows;
	HotkeyWindows.Next = none;
	HotkeyWindows.Sentinel = HotkeyWindows;
	Cursor = NormalCursor;
	// End:0x335
	if(__NFUN_119__(ConsoleClass, none))
	{
		ConsoleWindow = UWindowConsoleWindow(CreateWindow(ConsoleClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000));
		// End:0x335
		if(__NFUN_119__(ConsoleWindow, none))
		{
			ConsoleWindow.HideWindow();
		}
	}
	return;
}
