// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuOptions.CreateMenuContents

function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(OptionsText, TitleFont, TitleAlign);
	GameChoice = AddChoice(GameOptionsText, GameOptionsHelp, ItemFont, ItemAlign);
	ClassicChoice = AddChoice(ClassicText, ClassicHelp, ItemFont, ItemAlign);
	ControlsChoice = AddChoice(ControlOptionsText, ControlOptionsHelp, ItemFont, ItemAlign);
	VideoChoice = AddChoice(VideoOptionsText, VideoOptionsHelp, ItemFont, ItemAlign);
	AudioChoice = AddChoice(AudioOptionsText, AudioOptionsHelp, ItemFont, ItemAlign);
	PerformanceChoice = AddChoice(PerformanceText, PerformanceHelp, ItemFont, ItemAlign);
	// End:0x124
	if(__NFUN_132__(__NFUN_129__(IsGameMenu()), GetGameSingle().xManager.bMoveAchevements))
	{
		AchChoice = AddChoice(AchText, AchHelp, ItemFont, ItemAlign);
	}
	// End:0x157
	if(GetLevel().IsSteamBuild())
	{
		PurgeChoice = AddChoice(PurgeText, PurgeHelp, ItemFont, ItemAlign);
	}
	// End:0x18C
	if(__NFUN_129__(GetLevel().IsDemoBuild()))
	{
		CreditsChoice = AddChoice(CreditsText, CreditsHelp, ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}

// obj decompile PLShell.PLMenuOptions.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x60
		case 2:
			// End:0x60
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x44
					case AudioChoice:
						GoToMenu(Class'PLShell.PLMenuAudio');
						bUseSuper = false;
						// End:0x60
						break;
					// End:0x5D
					case CreditsChoice:
						RollCredits();
						bUseSuper = false;
						// End:0x60
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
		// End:0xFFFF
		default:
			// End:0x7C
			if(bUseSuper)
			{
				super.Notify(C, E);
			}
			return;
			break;
	}
}

// obj decompile PLShell.PLMenuOptions.RollCredits

function RollCredits()
{
	local @NULL UseGame;

	UseGame = GetGameSingle();
	UseGame.ForcedLoadTex = BlackBackground;
	GoBack();
	HideMenu();
	UseGame.StopSceneManagers();
	UseGame.SendPlayerTo(UseGame.GetPlayer(), RollCreditsURL);
	return;
}
