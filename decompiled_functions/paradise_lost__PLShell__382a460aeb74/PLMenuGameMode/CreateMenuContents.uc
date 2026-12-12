Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGameMode.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, ItemAlign);
	ItemHeight = 32.0000000;
	ItemFont = 6;
	PLChoice = AddChoice(PLStartText, PLStartHelp, ItemFont, ItemAlign);
	TWPChoice = AddChoice(TWPStartText, TWPStartHelp, ItemFont, ItemAlign);
	BaseGameChoice = AddChoice(BaseGameText, BaseGameHelp, ItemFont, ItemAlign);
	// End:0xB1
	if(SeekritOptionAllowed())
	{
		CustomDifficultyChoice = AddChoice(CustomDifficultyText, "", ItemFont, ItemAlign);
	}
	// End:0xE7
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
