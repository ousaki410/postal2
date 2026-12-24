// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuMain.CreateMenuContents

function CreateMenuContents()
{
	super(BaseMenuBig).CreateMenuContents();
	TitleTexture = PLTitleTex;
	AddTitleBitmap(TitleTexture);
	NewChoice = AddChoice(NewGameText, "", ItemFont, ItemAlign);
	// End:0x71
	if(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), GetGameSingle().VerifySeqTime(true)))
	{
		ShellRootWindow(Root).bverified = true;
	}
	LoadChoice = AddChoice(LoadGameText, OptionUnavailableInDemoHelpText, ItemFont, ItemAlign);
	// End:0xC9
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		DebugChoice = AddChoice(DebugText, DebugHelp, ItemFont, ItemAlign);
	}
	// End:0x112
	if(GetGameSingle().IsHoliday('SeasonalAprilFools'))
	{
		DLCChoice = AddChoice(DLCText, "", ItemFont, ItemAlign);
		DLCChoice.SetTextColor(DLCTextColor);
	}
	OptionsChoice = AddChoice(OptionsText, "", ItemFont, ItemAlign);
	ExitChoice = AddChoice(ExitGameText, "", ItemFont, ItemAlign);
	LoadChoice.bActive = __NFUN_129__(GetLevel().IsDemoBuild());
	ShellRootWindow(Root).bFixSave = false;
	AddSocialIcons();
	return;
}

// obj decompile PLShell.PLMenuMain.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x100
		case 2:
			// End:0x100
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x60
					case NewChoice:
						SetSingleplayer();
						ShellRootWindow(Root).bVerifiedPicked = false;
						GoToMenu(Class'PLShell.PLMenuGameMode');
						bUseSuper = false;
						// End:0x100
						break;
					// End:0x7E
					case OptionsChoice:
						GoToMenu(Class'PLShell.PLMenuOptions');
						bUseSuper = false;
						// End:0x100
						break;
					// End:0xFD
					case DebugChoice:
						Root.ShowModal(Root.CreateWindow(Class'PLShell.PLShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						bUseSuper = false;
						// End:0x100
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
		// End:0xFFFF
		default:
			// End:0x11C
			if(bUseSuper)
			{
				super.Notify(C, E);
			}
			return;
			break;
	}
}
