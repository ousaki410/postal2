Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.CreateRootWindow'
function CreateRootWindow()
{
	local @NULL Canvas;

	// End:0x36
	if(__NFUN_119__(Canvas, none))
	{
		OldClipX = Canvas.ClipX;
		OldClipY = Canvas.ClipY;		
	}
	else
	{
		OldClipX = 0.0000000;
		OldClipY = 0.0000000;
	}
	__NFUN_231__(__NFUN_112__("Creating root window: ", RootWindow));
	Root = new (none) Class<UWindowRootWindow>(DynamicLoadObject(RootWindow, Class'Core.Class'));
	Root.BeginPlay();
	Root.WinTop = 0.0000000;
	Root.WinLeft = 0.0000000;
	// End:0x165
	if(__NFUN_119__(Canvas, none))
	{
		Root.WinWidth = __NFUN_172__(Canvas.ClipX, Root.GUIScale);
		Root.WinHeight = __NFUN_172__(Canvas.ClipY, Root.GUIScale);
		Root.RealWidth = Canvas.ClipX;
		Root.RealHeight = Canvas.ClipY;		
	}
	else
	{
		Root.WinWidth = 0.0000000;
		Root.WinHeight = 0.0000000;
		Root.RealWidth = 0.0000000;
		Root.RealHeight = 0.0000000;
	}
	Root.ClippingRegion.X = 0;
	Root.ClippingRegion.Y = 0;
	Root.ClippingRegion.W = int(Root.WinWidth);
	Root.ClippingRegion.H = int(Root.WinHeight);
	Root.bUWindowActive = bUWindowActive;
	Root.Created();
	bCreatedRoot = true;
	ConsoleWindow = UWindowConsoleWindow(Root.CreateWindow(ConsoleClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000));
	// End:0x298
	if(__NFUN_129__(bShowConsole))
	{
		HideConsole();
	}
	UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(" ");
	i = 0;
	J0x2C8:

	// End:0x30F [Loop If]
	if(__NFUN_150__(i, 4))
	{
		UWindowConsoleClientWindow(ConsoleWindow.ClientArea).TextArea.AddText(MsgText[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2C8;
	}
	return;
}
