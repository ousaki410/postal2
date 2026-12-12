Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuStart.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	DifficultyCombo = AddComboBox(DifficultyText, DifficultyHelp, ItemFont);
	DifficultyCombo.List.MaxVisible = 16;
	// End:0x9A
	if(DaySelectUnlocked())
	{
		DayCombo = AddComboBox(DayComboText, DayComboHelp, ItemFont);
		DayCombo.EditBoxWidth = __NFUN_171__(DayCombo.WinWidth, 0.5000000);
	}
	ItemFont = 5;
	ItemHeight = 25.0000000;
	// End:0xEB
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	SkipCheckbox = AddCheckbox(SkipText, SkipHelp, ItemFont);
	SkipCheckbox.SetValue(false);
	ItemFont = 6;
	ItemHeight = 32.0000000;
	StartChoice = AddChoice(StartText, "", ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	LoadValues();
	// End:0x198
	if(__NFUN_129__(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu))
	{
		DifficultyCombo.List.RemoveItem(15);
	}
	return;
}
