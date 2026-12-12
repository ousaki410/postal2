Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuInput.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(InputTitleText, TitleFont, TitleAlign);
	ItemFont = 5;
	SenseInGameSlider = AddSlider(SenseInGameText, SenseInGameHelp, ItemFont, 0, 10);
	AutoSlopeCheckbox = AddCheckbox(AutoSlopeText, AutoSlopeHelp, ItemFont);
	InvertMouseCheckbox = AddCheckbox(InvertMouseText, InvertMouseHelp, ItemFont);
	EnableJoystickCheckbox = AddCheckbox(EnableJoystickText, EnableJoystickHelp, ItemFont);
	// End:0xAC
	if(PlatformIsSteamDeck())
	{
		EnableJoystickCheckbox.bDisabled = true;
	}
	// End:0xD3
	if(PlatformIsWindows())
	{
		EnableXJoystickCheckbox = AddCheckbox(EnableXJoystickText, EnableXJoystickHelp, ItemFont);		
	}
	else
	{
		EnableXJoystickCheckboxLinux = AddCheckbox(EnableXJoystickTextLinux, EnableXJoystickHelpLinux, ItemFont);
		// End:0x108
		if(PlatformIsSteamDeck())
		{
			EnableXJoystickCheckboxLinux.bDisabled = true;
		}
	}
	JoystickTypeCombo = AddComboBox(JoystickTypeText, JoystickTypeHelp, ItemFont);
	JoystickTypeCombo.List.MaxVisible = FPSHUD(GetPlayerOwner().myHUD).MyButtons.GetJoystickCount();
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
