Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.Created'
function Created()
{
	local int Selection;

	super(UBrowserPageWindow).Created();
	GetGameSingle().bNoHolidays = false;
	GetGameSingle().__NFUN_536__();
	val = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo GameDifficultyNumber")));
	// End:0xD1
	if(__NFUN_130__(__NFUN_154__(val, 16), __NFUN_132__(__NFUN_114__(ShellRootWindow(Root).MyMenu.Class, Class'Shell.MenuSeekrit'), ShellRootWindow(Root).MyMenu.__NFUN_303__('PLMenuSeekrit'))))
	{
		bInCustomMode = true;
	}
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x12B
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "Error: Missing UMenuBotmatchClientWindow parent."));
	}
	GameCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 10.0000000, ControlOffset, ControlWidth, ControlHeight));
	GameCombo.SetButtons(true);
	GameCombo.SetText(GameTypeText);
	GameCombo.SetHelpText(GameTypeHelp);
	GameCombo.SetFont(ControlFont);
	GameCombo.SetEditable(false);
	GameCombo.EditBoxWidth = 240.0000000;
	// End:0x26A
	if(__NFUN_129__(bInCustomMode))
	{
		DifficultyCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 365.0000000, ControlOffset, ControlWidth, ControlHeight));
		DifficultyCombo.SetButtons(true);
		DifficultyCombo.SetText(DifficultyText);
		DifficultyCombo.SetHelpText(DifficultyHelp);
		DifficultyCombo.SetFont(ControlFont);
		DifficultyCombo.SetEditable(false);
		DifficultyCombo.EditBoxWidth = 150.0000000;
	}
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 1.5000000));
	ControlLeft = 10.0000000;
	ControlWidth = 130.0000000;
	ClassicCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	ClassicCheck.SetText(ClassicText);
	ClassicCheck.SetHelpText(ClassicHelp);
	ClassicCheck.SetFont(9);
	ClassicCheck.bChecked = false;
	ClassicCheck.bDisabled = false;
	ClassicCheck.Align = 4;
	// End:0x394
	if(bInCustomMode)
	{
		CustomBool = MenuStart(ShellRootWindow(Root).MyMenu).ClassicGameCheckbox.bChecked;
		WorkshopStartGameCW(BotmatchParent).bClassic = CustomBool;
		ClassicCheck.SetValue(CustomBool);
	}
	// End:0x4A9
	if(GetGameSingle().SeqTimeVerified())
	{
		__NFUN_184__(ControlLeft, __NFUN_174__(ControlWidth, float(15)));
		EnhancedCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
		EnhancedCheck.SetText(EnhancedText);
		EnhancedCheck.SetHelpText(EnhancedHelp);
		EnhancedCheck.SetFont(9);
		EnhancedCheck.bChecked = false;
		EnhancedCheck.Align = 4;
		// End:0x4A9
		if(bInCustomMode)
		{
			CustomBool = MenuStart(ShellRootWindow(Root).MyMenu).EnhancedCheckbox.bChecked;
			WorkshopStartGameCW(BotmatchParent).bEnhanced = CustomBool;
			EnhancedCheck.SetValue(CustomBool);
		}
	}
	__NFUN_184__(ControlLeft, __NFUN_174__(ControlWidth, float(15)));
	SkipCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	SkipCheck.SetText(SkipText);
	SkipCheck.SetHelpText(SkipHelp);
	SkipCheck.SetFont(9);
	SkipCheck.bChecked = false;
	SkipCheck.Align = 4;
	// End:0x5AB
	if(bInCustomMode)
	{
		CustomBool = MenuStart(ShellRootWindow(Root).MyMenu).SkipCheckbox.bChecked;
		WorkshopStartGameCW(BotmatchParent).bSkipIntro = CustomBool;
		SkipCheck.SetValue(CustomBool);
	}
	// End:0x6C5
	if(GetGameSingle().IsHoliday('ANY_HOLIDAY'))
	{
		__NFUN_184__(ControlLeft, __NFUN_174__(ControlWidth, float(15)));
		NoHolidaysCheckbox = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
		NoHolidaysCheckbox.SetText(NoHolidaysText);
		NoHolidaysCheckbox.SetHelpText(NoHolidaysHelp);
		NoHolidaysCheckbox.SetFont(9);
		NoHolidaysCheckbox.bChecked = false;
		NoHolidaysCheckbox.Align = 4;
		// End:0x6C5
		if(bInCustomMode)
		{
			CustomBool = MenuStart(ShellRootWindow(Root).MyMenu).NoHolidaysCheckbox.bChecked;
			WorkshopStartGameCW(BotmatchParent).bNoHolidays = CustomBool;
			NoHolidaysCheckbox.SetValue(CustomBool);
		}
	}
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 4.0000000));
	GameSummaryWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	GameSummaryWindow.bAutoScrollbar = true;
	GameSummaryWindow.bScrollOnResize = false;
	GameSummaryWindow.bTopCentric = true;
	SummaryWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	SummaryWindow.bAutoScrollbar = true;
	SummaryWindow.bScrollOnResize = false;
	SummaryWindow.bTopCentric = true;
	ScreenshotWindow = UMenuScreenshotCW(CreateWindow(Class'Shell.WorkshopScreenshotCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	Selection = FillInGameCombo();
	BotmatchParent.GameType = Games[Selection];
	BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
	GameCombo.SetSelectedIndex(Selection);
	UseClass = Class<P2GameInfoSingle>(BotmatchParent.GameClass);
	Desc = UseClass.default.GameDescription;
	// End:0x867
	if(__NFUN_122__(Desc, ""))
	{
		Desc = GameDescriptionMissingText;
	}
	GameSummaryWindow.Clear();
	GameSummaryWindow.AddText(Desc);
	// End:0x8DF
	if(__NFUN_119__(ClassicCheck, none))
	{
		// End:0x8CE
		if(__NFUN_129__(UseClass.default.bAllowClassicGame))
		{
			ClassicCheck.bDisabled = true;
			ClassicCheck.bChecked = false;			
		}
		else
		{
			ClassicCheck.bDisabled = false;
		}
	}
	return;
}
