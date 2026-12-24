// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLDebugMenu.CreateMenuContents

function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(TitleText, TitleFont, TitleAlign);
	MondayChoice = AddChoice(MondayText, MondayHelp, ItemFont, ItemAlign);
	TuesdayChoice = AddChoice(TuesdayText, TuesdayHelp, ItemFont, ItemAlign);
	WednesdayChoice = AddChoice(WednesdayText, WednesdayHelp, ItemFont, ItemAlign);
	ThursdayChoice = AddChoice(ThursdayText, ThursdayHelp, ItemFont, ItemAlign);
	FridayChoice = AddChoice(FridayText, FridayHelp, ItemFont, ItemAlign);
	ShowdownChoice = AddChoice(ShowdownText, ShowdownHelp, ItemFont, ItemAlign);
	ApocalypseChoice = AddChoice(ApocalypseText, ApocalypseHelp, ItemFont, ItemAlign);
	MondayChoice2 = AddChoice(MondayText2, MondayHelp2, ItemFont, ItemAlign);
	TuesdayChoice2 = AddChoice(TuesdayText2, TuesdayHelp2, ItemFont, ItemAlign);
	WednesdayChoice2 = AddChoice(WednesdayText2, WednesdayHelp2, ItemFont, ItemAlign);
	ThursdayChoice2 = AddChoice(ThursdayText2, ThursdayHelp2, ItemFont, ItemAlign);
	FridayChoice2 = AddChoice(FridayText2, FridayHelp2, ItemFont, ItemAlign);
	ShowdownChoice2 = AddChoice(ShowdownText2, ShowdownHelp2, ItemFont, ItemAlign);
	ApocalypseChoice2 = AddChoice(ApocalypseText2, ApocalypseHelp2, ItemFont, ItemAlign);
	WarpChoice = AddChoice(WarpText, WarpHelp, ItemFont, ItemAlign);
	CompleteTodaysErrandsChoice = AddChoice(CompleteTodaysErrandsText, CompleteTodaysErrandsHelp, ItemFont, ItemAlign);
	ResetCopsChoice = AddChoice(ResetCopsText, ResetCopsHelp, ItemFont, ItemAlign);
	LoadoutChoice = AddChoice(LoadoutText, LoadoutHelp, ItemFont, ItemAlign);
	DisableDebugChoice = AddChoice(DisableDebugText, DisableDebugHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	FPSPlayer(GetPlayerOwner()).ForceDebugMenu();
	return;
}

// obj decompile PLShell.PLDebugMenu.Notify

function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x3D0
		case 2:
			// End:0x3CD
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x61
					case ResetCopsChoice:
						GetPlayerOwner().ConsoleCommand("ResetCops");
						GoBack();
						HideMenu();
						// End:0x3CD
						break;
					// End:0xA3
					case CompleteTodaysErrandsChoice:
						GetPlayerOwner().ConsoleCommand("SetTodaysErrandsComplete");
						GoBack();
						HideMenu();
						// End:0x3CD
						break;
					// End:0xD5
					case MondayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 1");
						// End:0x3CD
						break;
					// End:0x107
					case TuesdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 2");
						// End:0x3CD
						break;
					// End:0x139
					case WednesdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 3");
						// End:0x3CD
						break;
					// End:0x16B
					case ThursdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 4");
						// End:0x3CD
						break;
					// End:0x19D
					case FridayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 5");
						// End:0x3CD
						break;
					// End:0x1CF
					case ShowdownChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 6");
						// End:0x3CD
						break;
					// End:0x201
					case ApocalypseChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 7");
						// End:0x3CD
						break;
					// End:0x232
					case LoadoutChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("loadout");
						// End:0x3CD
						break;
					// End:0x250
					case MondayChoice2:
						GoBack();
						HideMenu();
						startday(0);
						// End:0x3CD
						break;
					// End:0x26E
					case TuesdayChoice2:
						GoBack();
						HideMenu();
						startday(1);
						// End:0x3CD
						break;
					// End:0x28D
					case WednesdayChoice2:
						GoBack();
						HideMenu();
						startday(2);
						// End:0x3CD
						break;
					// End:0x2AC
					case ThursdayChoice2:
						GoBack();
						HideMenu();
						startday(3);
						// End:0x3CD
						break;
					// End:0x2CB
					case FridayChoice2:
						GoBack();
						HideMenu();
						startday(4);
						// End:0x3CD
						break;
					// End:0x2EA
					case ShowdownChoice2:
						GoBack();
						HideMenu();
						startday(5);
						// End:0x3CD
						break;
					// End:0x309
					case ApocalypseChoice2:
						GoBack();
						HideMenu();
						startday(6);
						// End:0x3CD
						break;
					// End:0x380
					case WarpChoice:
						Root.ShowModal(Root.CreateWindow(Class'PLShell.PLShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						// End:0x3CD
						break;
					// End:0x3B9
					case DisableDebugChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("enabledebugmenu");
						// End:0x3CD
						break;
					// End:0x3CA
					case BackChoice:
						GoBack();
						// End:0x3CD
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x3D3
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x3CD! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}

// obj decompile PLShell.PLDebugMenu.startday

function startday()
{
	local int dayno;

	PSG = P2GameInfoSingle(GetPlayerOwner().Level.Game);
	// End:0x30
	if(__NFUN_114__(PSG, none))
	{
		return;
	}
	switch(dayno)
	{
		// End:0x52
		case 0:
			URL = PSG.StartFirstDayURL;
			// End:0x9B
			break;
		// End:0xFFFF
		default:
			URL = PSG.Days[dayno].StartDayURL;
			// End:0x98
			if(__NFUN_122__(URL, ""))
			{
				URL = PSG.StartNextDayURL;
			}
			// End:0x9B
			break;
			break;
	}
	PSG.SetDay(__NFUN_146__(dayno, 1), URL);
	return;
}
