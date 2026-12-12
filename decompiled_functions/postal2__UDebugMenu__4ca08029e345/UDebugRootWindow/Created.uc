Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugRootWindow.Created'
function Created()
{
	super.Created();
	MenuBar = UDebugMenuBar(CreateWindow(Class'UDebugMenu.UDebugMenuBar', 50.0000000, 0.0000000, 500.0000000, 16.0000000));
	MenuBar.HideWindow();
	Resized();
	return;
}
