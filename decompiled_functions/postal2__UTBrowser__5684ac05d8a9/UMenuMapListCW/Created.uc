Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.Created'
function Created()
{
	super(UWindowWindow).Created();
	bNoClientBorder = true;
	BotmatchParent = UMenuBotmatchClientWindow(OwnerWindow);
	FrameExclude = UMenuMapListFrameCW(CreateWindow(Class'UTBrowser.UMenuMapListFrameCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	FrameInclude = UMenuMapListFrameCW(CreateWindow(Class'UTBrowser.UMenuMapListFrameCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	Exclude = UMenuMapListExclude(CreateWindow(Class'UTBrowser.UMenuMapListExclude', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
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
	return;
}
