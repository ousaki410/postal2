Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGameModeToo.CreateMenuContents'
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
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	return;
}
