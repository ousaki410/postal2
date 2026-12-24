// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuGame.CreateMenuContents

function CreateMenuContents()
{
	local string OptionsHelpText;

	super(BaseMenuBig).CreateMenuContents();
	bOptionsActive = true;
	bLoadActive = true;
	bSaveActive = true;
	// End:0x6A
	if(GetGameSingle().IsCinematic())
	{
		OptionsHelpText = DisabledForCinematicHelpText;
		bOptionsActive = false;
		LoadHelpText = DisabledForCinematicHelpText;
		SaveHelpText = DisabledForCinematicHelpText;
		bLoadActive = false;
		bSaveActive = false;
	}
	// End:0x9D
	if(__NFUN_129__(GetGameSingle().IsSaveAllowed(P2Player(GetPlayerOwner()))))
	{
		bSaveActive = false;
		SaveHelpText = DisabledNowText;
	}
	// End:0xD6
	if(GetLevel().IsDemoBuild())
	{
		LoadHelpText = OptionUnavailableInDemoHelpText;
		SaveHelpText = OptionUnavailableInDemoHelpText;
		bLoadActive = false;
		bSaveActive = false;
	}
	AddTitleBitmap(TitleTexture);
	// End:0x139
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), GetGameSingle().FinallyOver()), __NFUN_129__(GetLevel().IsDemoBuild())))
	{
		CheatsChoice = AddChoice(CheatsText, CheatsHelp, ItemFont, ItemAlign);
	}
	// End:0x171
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		DebugChoice = AddChoice(DebugText, DebugHelp, ItemFont, ItemAlign);
	}
	SaveChoice = AddChoice(SaveText, SaveHelpText, ItemFont, ItemAlign);
	LoadChoice = AddChoice(LoadGameText, LoadHelpText, ItemFont, ItemAlign);
	OptionsChoice = AddChoice(OptionsText, OptionsHelpText, ItemFont, ItemAlign);
	AchChoice = AddChoice(AchText, AchHelpText, ItemFont, ItemAlign);
	QuitChoice = AddChoice(QuitText, "", ItemFont, ItemAlign);
	DesktopQuitChoice = AddChoice(DesktopQuitText, "", ItemFont, ItemAlign);
	ResumeChoice = AddChoice(ResumeText, "", ItemFont, ItemAlign);
	OptionsChoice.bActive = bOptionsActive;
	SaveChoice.bActive = bSaveActive;
	LoadChoice.bActive = bLoadActive;
	return;
}

// obj decompile PLShell.PLMenuGame.LaunchDebugMenu

function LaunchDebugMenu()
{
	local @NULL GameInfo;

	GameInfo = GetPlayerOwner().Level.Game;
	// End:0x3C
	if(__NFUN_119__(TWPGameInfo(GameInfo), none))
	{
		GoToMenu(Class'PLShell.PLDebugMenu_TwoWeeks');		
	}
	else
	{
		GoToMenu(Class'PLShell.PLDebugMenu');
	}
	return;
}

// obj decompile PLShell.PLMenuGame.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x76
		case 2:
			switch(C)
			{
				// End:0x39
				case CheatsChoice:
					GoToMenu(Class'PLShell.PLMenuCheats');
					bUseSuper = false;
					// End:0x73
					break;
				// End:0x57
				case OptionsChoice:
					GoToMenu(Class'PLShell.PLMenuOptions');
					bUseSuper = false;
					// End:0x73
					break;
				// End:0x70
				case DebugChoice:
					LaunchDebugMenu();
					bUseSuper = false;
					// End:0x73
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x79
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x95
	if(bUseSuper)
	{
		super.Notify(C, E);		
	}
	else
	{
		super(ShellMenuCW).Notify(C, E);
	}
	return;
}
