Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	DifficultyCombo = AddComboBox(DifficultyText, DifficultyHelp, ItemFont);
	DifficultyCombo.List.MaxVisible = 16;
	GetGameSingle().bNoHolidays = false;
	GetGameSingle().__NFUN_536__();
	ItemFont = 5;
	ItemHeight = 23.0000000;
	// End:0xE3
	if(__NFUN_130__(GetGameSingle().IsHoliday('ANY_HOLIDAY'), __NFUN_129__(GetGameSingle().IsHoliday('SeasonalAprilFools'))))
	{
		NoHolidaysCheckbox = AddCheckbox(NoHolidaysText, NoHolidaysHelp, ItemFont);
		NoHolidaysCheckbox.SetValue(false);
	}
	// End:0x121
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	ClassicGameCheckbox = AddCheckbox(ClassicGameText, ClassicGameHelp, ItemFont);
	ClassicGameCheckbox.SetValue(false);
	SkipCheckbox = AddCheckbox(SkipText, SkipHelp, ItemFont);
	SkipCheckbox.SetValue(false);
	ItemFont = 6;
	ItemHeight = 32.0000000;
	StartAW7 = AddChoice(StartAW7Text, StartAW7Help, ItemFont, 0);
	StartMF = AddChoice(StartMFText, StartMFHelp, ItemFont, 0);
	StartWeekend = AddChoice(StartWeekendText, StartWeekendHelp, ItemFont, 0);
	// End:0x214
	if(GetLevel().IsSteamBuild())
	{
		StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, 0);		
	}
	else
	{
		StartWorkshop = AddChoice(StartCustomText, StartCustomHelp, ItemFont, 0);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	LoadValues();
	return;
}
