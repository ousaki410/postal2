Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.Created'
function Created()
{
	super(UWindowGrid).Created();
	RowHeight = 12.0000000;
	CreateColumns();
	Menu = UBrowserRightClickMenu(Root.CreateWindow(UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).RightClickMenuClass, 0.0000000, 0.0000000, 100.0000000, 100.0000000, self));
	Menu.HideWindow();
	return;
}
