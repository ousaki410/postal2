Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListPage.Created'
function Created()
{
	super.Created();
	MapWindow = WorkshopGameMapListCW(CreateWindow(Class'Shell.WorkshopGameMapListCW', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	ScreenshotWindow = WorkshopScreenshotCW(CreateWindow(Class'Shell.WorkshopScreenshotCW', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	LoadButton = WorkshopGameMapListLoadButton(CreateControl(Class'Shell.WorkshopGameMapListLoadButton', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	return;
}
