Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart_AWP.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	// End:0x5D
	if(__NFUN_129__(StartCustomMode()))
	{
		DifficultyCombo = AddComboBox(DifficultyText, DifficultyHelp, ItemFont);
		DifficultyCombo.List.MaxVisible = 16;
	}
	// End:0x81
	if(GameModeCompleted())
	{
		DayCombo = AddComboBox(DayComboText, DayComboHelp, ItemFont);
	}
	GetGameSingle().bNoHolidays = false;
	GetGameSingle().__NFUN_536__();
	ItemFont = 5;
	ItemHeight = 20.0000000;
	// End:0x112
	if(__NFUN_130__(GetGameSingle().IsHoliday('ANY_HOLIDAY'), __NFUN_129__(GetGameSingle().IsHoliday('SeasonalAprilFools'))))
	{
		NoHolidaysCheckbox = AddCheckbox(NoHolidaysText, NoHolidaysHelp, ItemFont);
		NoHolidaysCheckbox.SetValue(false);
	}
	// End:0x150
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	ClassicGameCheckbox = AddCheckbox(ClassicGameText, ClassicGameHelp, ItemFont);
	ClassicGameCheckbox.SetValue(false);
	SkipCheckbox = AddCheckbox(SkipText, SkipHelp, ItemFont);
	SkipCheckbox.SetValue(false);
	ItemHeight = 32.0000000;
	ItemFont = 6;
	CreateStartOption();
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	LoadValues();
	return;
}
