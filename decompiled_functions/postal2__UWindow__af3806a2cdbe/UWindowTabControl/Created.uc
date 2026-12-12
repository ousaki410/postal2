Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControl.Created'
function Created()
{
	super.Created();
	SelectedTab = none;
	TabArea = UWindowTabControlTabArea(CreateWindow(Class'UWindow.UWindowTabControlTabArea', 0.0000000, 0.0000000, __NFUN_175__(__NFUN_175__(__NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth), LookAndFeel.Size_ScrollbarWidth), float(10)), __NFUN_174__(LookAndFeel.Size_TabAreaHeight, LookAndFeel.Size_TabAreaOverhangHeight)));
	TabArea.bAlwaysOnTop = true;
	LeftButton = UWindowTabControlLeftButton(CreateWindow(Class'UWindow.UWindowTabControlLeftButton', __NFUN_175__(WinWidth, float(20)), 0.0000000, 10.0000000, 12.0000000));
	RightButton = UWindowTabControlRightButton(CreateWindow(Class'UWindow.UWindowTabControlRightButton', __NFUN_175__(WinWidth, float(10)), 0.0000000, 10.0000000, 12.0000000));
	return;
}
