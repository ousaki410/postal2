Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCListCW.Created'
function Created()
{
	super(UWindowWindow).Created();
	bNoClientBorder = true;
	BotmatchParent = UMenuBotmatchClientWindow(OwnerWindow);
	FrameExclude = UMenuMapListFrameCW(CreateWindow(Class'UTBrowser.UMenuMapListFrameCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	FrameInclude = UMenuMapListFrameCW(CreateWindow(Class'UTBrowser.UMenuMapListFrameCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	Exclude = UMenuMapListExclude(CreateWindow(Class'Shell.DLCListExclude', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	FrameExclude.frame.SetFrame(Exclude);
	Include = UMenuMapListInclude(CreateWindow(Class'UTBrowser.UMenuMapListInclude', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	FrameInclude.frame.SetFrame(Include);
	Exclude.Register(self);
	Include.Register(self);
	Exclude.SetHelpText(ExcludeHelp);
	Include.SetHelpText(IncludeHelp);
	Include.DoubleClickList = Exclude;
	Exclude.DoubleClickList = Include;
	LoadMapList();
	Exclude.SetSelected(0.0000000, 0.0000000);
	return;
}
