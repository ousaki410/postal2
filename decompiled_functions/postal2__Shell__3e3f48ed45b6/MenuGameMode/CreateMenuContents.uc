Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameMode.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, ItemAlign);
	ItemHeight = 20.0000000;
	ItemFont = 5;
	// End:0x60
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		OldStartChoice = AddChoice(OldStartText, "", ItemFont, ItemAlign);
	}
	ItemHeight = 32.0000000;
	ItemFont = 6;
	P2Choice = AddChoice(StartMFText, StartMFHelp, ItemFont, ItemAlign);
	AWChoice = AddChoice(StartWeekendText, StartWeekendHelp, ItemFont, ItemAlign);
	AWPChoice = AddChoice(StartAW7Text, StartAW7Help, ItemFont, ItemAlign);
	// End:0xF9
	if(SeekritOptionAllowed())
	{
		CustomDifficultyChoice = AddChoice(CustomDifficultyText, "", ItemFont, ItemAlign);
	}
	// End:0x12F
	if(GetLevel().IsSteamBuild())
	{
		StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, ItemAlign);		
	}
	else
	{
		StartWorkshop = AddChoice(StartCustomText, StartCustomHelp, ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	return;
}
